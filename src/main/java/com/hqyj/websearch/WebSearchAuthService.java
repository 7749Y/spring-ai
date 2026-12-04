package com.hqyj.websearch;

import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 联网搜索接口的登录校验。
 *
 * <p>与项目现有登录体系保持一致：请求头 token → Redis 中的邮箱 → app_user.id。
 * 不信任前端传入的 userId，也不记录 token 内容。</p>
 */
@Service
public class WebSearchAuthService {

    private final StringRedisTemplate redis;
    private final JdbcTemplate jdbcTemplate;

    public WebSearchAuthService(StringRedisTemplate redis, JdbcTemplate jdbcTemplate) {
        this.redis = redis;
        this.jdbcTemplate = jdbcTemplate;
    }

    /**
     * @return 当前用户 id；token 缺失、过期或用户不存在时返回 null
     */
    public Long currentUserId(String token) {
        if (token == null || token.isBlank()) {
            return null;
        }
        String email = redis.opsForValue().get("token:" + token);
        if (email == null || email.isBlank()) {
            return null;
        }
        List<Long> ids = jdbcTemplate.queryForList(
                "SELECT id FROM app_user WHERE email = ?", Long.class, email);
        return ids.isEmpty() ? null : ids.get(0);
    }
}
