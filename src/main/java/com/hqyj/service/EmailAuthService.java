package com.hqyj.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.mail.MailException;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.time.Duration;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;

@Service
public class EmailAuthService {

    private static final SecureRandom RANDOM = new SecureRandom();
    private static final Duration CODE_TTL = Duration.ofMinutes(5);
    private static final Duration COOLDOWN_TTL = Duration.ofSeconds(60);
    private static final Duration TOKEN_TTL = Duration.ofDays(7);

    private final JdbcTemplate jdbcTemplate;
    private final StringRedisTemplate redis;
    private final JavaMailSender mailSender;

    @Value("${spring.mail.username}")
    private String fromEmail;

    public EmailAuthService(JdbcTemplate jdbcTemplate,
                            StringRedisTemplate redis,
                            JavaMailSender mailSender) {
        this.jdbcTemplate = jdbcTemplate;
        this.redis = redis;
        this.mailSender = mailSender;
    }

    /**
     * 发送邮箱验证码。60 秒内重复请求直接返回“已发送”，不重复发信、不覆盖验证码。
     */
    public Map<String, Object> sendCode(String email, String scene) {
        String normalized = normalize(email);
        boolean exists = exists(normalized);

        if ("register".equals(scene) && exists) {
            return fail("邮箱已注册，请直接登录");
        }
        if ("login".equals(scene) && !exists) {
            return fail("邮箱未注册，请先注册");
        }

        String cooldownKey = "email:code:cooldown:" + scene + ":" + normalized;
        Boolean first = redis.opsForValue().setIfAbsent(cooldownKey, "1", COOLDOWN_TTL);
        if (!Boolean.TRUE.equals(first)) {
            return ok("验证码已发送，请查收邮箱");
        }

        String code = String.format("%06d", RANDOM.nextInt(1_000_000));
        String codeKey = codeKey(scene, normalized);
        redis.opsForValue().set(codeKey, code, CODE_TTL);

        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom(fromEmail);
            message.setTo(normalized);
            message.setSubject("智能办公助手验证码");
            message.setText("您的验证码是：" + code + "，5 分钟内有效。如非本人操作请忽略。");
            mailSender.send(message);
        } catch (MailException e) {
            redis.delete(codeKey);
            redis.delete(cooldownKey);
            return fail("验证码发送失败，请检查邮箱地址或稍后重试");
        }

        return ok("验证码已发送，请查收邮箱");
    }

    /**
     * 邮箱注册：校验验证码后创建用户并直接返回 token。
     */
    public Map<String, Object> register(String email, String code) {
        String normalized = normalize(email);
        if (exists(normalized)) {
            return fail("邮箱已注册，请直接登录");
        }

        String error = checkCode("register", normalized, code);
        if (error != null) {
            return fail(error);
        }

        try {
            jdbcTemplate.update("INSERT INTO app_user (email) VALUES (?)", normalized);
        } catch (DuplicateKeyException e) {
            return fail("邮箱已注册，请直接登录");
        }

        redis.delete(codeKey("register", normalized));
        return issueToken(normalized);
    }

    /**
     * 邮箱登录：校验验证码后返回 token。
     */
    public Map<String, Object> login(String email, String code) {
        String normalized = normalize(email);
        if (!exists(normalized)) {
            return fail("邮箱未注册，请先注册");
        }

        String error = checkCode("login", normalized, code);
        if (error != null) {
            return fail(error);
        }

        redis.delete(codeKey("login", normalized));
        return issueToken(normalized);
    }

    /**
     * 根据 token 返回当前用户。
     */
    public Map<String, Object> me(String token) {
        if (token == null || token.isBlank()) {
            return fail("未登录");
        }
        String email = redis.opsForValue().get("token:" + token);
        if (email == null) {
            return fail("未登录");
        }
        Long id = findId(email);
        if (id == null) {
            return fail("未登录");
        }
        return Map.of(
                "success", true,
                "email", email,
                "userId", String.valueOf(id)
        );
    }

    /**
     * 退出登录，删除 Redis 中的 token。
     */
    public Map<String, Object> logout(String token) {
        if (token != null && !token.isBlank()) {
            redis.delete("token:" + token);
        }
        return ok("已退出登录");
    }

    private Map<String, Object> issueToken(String email) {
        Long id = findId(email);
        if (id == null) {
            return fail("用户不存在");
        }

        String token = UUID.randomUUID().toString().replace("-", "");
        redis.opsForValue().set("token:" + token, email, TOKEN_TTL);
        return Map.of(
                "success", true,
                "token", token,
                "email", email,
                "userId", String.valueOf(id)
        );
    }

    private String checkCode(String scene, String email, String code) {
        if (code == null || code.isBlank()) {
            return "请输入验证码";
        }
        String saved = redis.opsForValue().get(codeKey(scene, email));
        if (saved == null) {
            return "验证码已过期，请重新获取";
        }
        if (!saved.equals(code)) {
            return "验证码错误";
        }
        return null;
    }

    private boolean exists(String email) {
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM app_user WHERE email = ?", Integer.class, email);
        return count != null && count > 0;
    }

    private Long findId(String email) {
        List<Long> ids = jdbcTemplate.queryForList(
                "SELECT id FROM app_user WHERE email = ?", Long.class, email);
        return ids.isEmpty() ? null : ids.get(0);
    }

    private String codeKey(String scene, String email) {
        return "email:code:" + scene + ":" + email;
    }

    private String normalize(String email) {
        return email == null ? "" : email.trim().toLowerCase(Locale.ROOT);
    }

    private Map<String, Object> ok(String message) {
        return Map.of("success", true, "message", message);
    }

    private Map<String, Object> fail(String message) {
        return Map.of("success", false, "message", message);
    }
}