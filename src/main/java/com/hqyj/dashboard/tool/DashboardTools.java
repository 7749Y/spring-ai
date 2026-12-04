package com.hqyj.dashboard.tool;

import com.hqyj.dashboard.DashboardService;
import org.springframework.ai.tool.annotation.Tool;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Map;

/**
 * 供 Agent 调用的数据看板工具。
 *
 * <p>看板是前端固定页面，本工具只读取聚合数据并返回看板地址，
 * 不支持“创建新看板”。</p>
 */
@Component
public class DashboardTools {

    private final DashboardService dashboardService;

    @Value("${app.frontend-url:http://localhost:5173}")
    private String frontendUrl;

    public DashboardTools(DashboardService dashboardService) {
        this.dashboardService = dashboardService;
    }

    @Tool(
            name = "getDashboardOverview",
            description = "获取固定数据看板的经营概览：销售总额、订单数、客户数、品类销售、Top 客户。"
                    + "用户要求查看看板、经营数据、销售概况时调用。"
                    + "看板是固定页面，不能创建新看板；返回结果里包含看板地址。"
    )
    public String getDashboardOverview() {
        try {
            Map<String, Object> data = dashboardService.overview();
            Map<String, Object> summary = asMap(data.get("summary"));
            if (summary == null) {
                return "看板数据获取失败：没有返回概览数据";
            }

            StringBuilder sb = new StringBuilder("经营看板概览：\n");
            sb.append("- 销售总额：").append(money(summary.get("totalSales"))).append('\n');
            sb.append("- 订单总数：").append(number(summary.get("totalOrders"))).append('\n');
            sb.append("- 销售件数：").append(number(summary.get("totalQuantitySold"))).append('\n');
            sb.append("- 客户总数：").append(number(summary.get("totalCustomers"))).append('\n');
            sb.append("- 平均客单价：").append(money(summary.get("averageOrderValue"))).append('\n');

            appendCategories(sb, data.get("categorySales"));
            appendTopCustomers(sb, data.get("topCustomers"));

            sb.append("看板地址：").append(baseUrl()).append("/dashboard");
            return sb.toString();
        } catch (Exception e) {
            return "看板数据获取失败，请稍后重试";
        }
    }

    private void appendCategories(StringBuilder sb, Object raw) {
        if (!(raw instanceof List<?> list) || list.isEmpty()) {
            return;
        }
        sb.append("\n品类销售额 Top 3：\n");
        int limit = Math.min(3, list.size());
        for (int i = 0; i < limit; i++) {
            Map<String, Object> item = asMap(list.get(i));
            if (item == null) {
                continue;
            }
            sb.append(i + 1).append(". ")
                    .append(item.get("category"))
                    .append("：").append(money(item.get("sales")))
                    .append('\n');
        }
    }

    private void appendTopCustomers(StringBuilder sb, Object raw) {
        if (!(raw instanceof List<?> list) || list.isEmpty()) {
            return;
        }
        sb.append("\n消费 Top 3 客户：\n");
        int limit = Math.min(3, list.size());
        for (int i = 0; i < limit; i++) {
            Map<String, Object> item = asMap(list.get(i));
            if (item == null) {
                continue;
            }
            sb.append(i + 1).append(". ")
                    .append(item.get("username"))
                    .append("：累计消费 ").append(money(item.get("totalSpent")))
                    .append("，订单 ").append(number(item.get("orderCount"))).append(" 笔")
                    .append('\n');
        }
    }

    private String baseUrl() {
        return frontendUrl == null ? "http://localhost:5173" : frontendUrl.replaceAll("/+$", "");
    }

    private static Map<String, Object> asMap(Object value) {
        if (!(value instanceof Map<?, ?> map)) {
            return null;
        }
        @SuppressWarnings("unchecked")
        Map<String, Object> result = (Map<String, Object>) map;
        return result;
    }

    private static String money(Object value) {
        return String.format("¥%,.2f", toDouble(value));
    }

    private static String number(Object value) {
        return String.format("%,d", toLong(value));
    }

    private static double toDouble(Object value) {
        return value instanceof Number number ? number.doubleValue() : 0.0;
    }

    private static long toLong(Object value) {
        return value instanceof Number number ? number.longValue() : 0L;
    }
}
