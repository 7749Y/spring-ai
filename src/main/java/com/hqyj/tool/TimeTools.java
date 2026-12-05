package com.hqyj.tool;

import org.springframework.ai.tool.annotation.Tool;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/**
 * 当前系统时间工具。
 *
 * <p>模型本身没有可靠的“现在”概念，涉及今天、明天、后天等相对日期时，
 * 必须先调用本工具，再基于返回值计算目标日期。</p>
 */
@Component
public class TimeTools {

    private static final ZoneId ZONE = ZoneId.of("Asia/Shanghai");
    private static final DateTimeFormatter DATE_TIME =
            DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss EEEE", Locale.CHINA);
    private static final DateTimeFormatter DATE =
            DateTimeFormatter.ofPattern("yyyy-MM-dd");

    @Tool(
            name = "getCurrentTime",
            description = "获取当前系统日期、时间和星期（Asia/Shanghai），同时返回今天、明天、后天的日期。"
                    + "任何涉及今天、明天、后天、下周等相对日期的计算都必须先调用本工具，不要凭记忆猜测当前日期。"
    )
    public String getCurrentTime() {
        ZonedDateTime now = ZonedDateTime.now(ZONE);
        LocalDate today = now.toLocalDate();

        return "当前时间：" + now.format(DATE_TIME) + "（" + ZONE + "）\n"
                + "今天：" + today.format(DATE) + "\n"
                + "明天：" + today.plusDays(1).format(DATE) + "\n"
                + "后天：" + today.plusDays(2).format(DATE);
    }
}
