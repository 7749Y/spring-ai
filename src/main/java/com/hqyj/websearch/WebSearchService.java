package com.hqyj.websearch;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 博查（Bocha）网页搜索客户端。
 *
 * <p>API Key 只从环境变量 BOCHA_API_KEY 读取，不落盘、不打印。
 * 接口文档：POST https://api.bochaai.com/v1/web-search</p>
 */
@Service
public class WebSearchService {

    /** 单次最多返回条数，与博查接口上限保持一致。 */
    public static final int MAX_COUNT = 10;

    /** 每条摘要最大字符数，避免工具结果过长挤占模型上下文。 */
    public static final int MAX_SNIPPET_LENGTH = 300;

    private static final String ENDPOINT = "https://api.bochaai.com/v1/web-search";
    private static final Duration CONNECT_TIMEOUT = Duration.ofSeconds(5);
    private static final Duration REQUEST_TIMEOUT = Duration.ofSeconds(20);

    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(CONNECT_TIMEOUT)
            .build();
    private final ObjectMapper objectMapper;

    @Value("${BOCHA_API_KEY:}")
    private String apiKey;

    public WebSearchService(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    /**
     * 搜索公开网页。
     *
     * @param query 搜索关键词
     * @param count 期望条数，自动限制在 1..{@value #MAX_COUNT}
     * @return 结果列表；无结果时返回空列表
     * @throws WebSearchException 未配置 Key、上游异常或网络失败
     */
    public List<WebSearchResult> search(String query, int count) {
        String keyword = query == null ? "" : query.trim();
        if (keyword.isEmpty()) {
            throw new WebSearchException("搜索关键词不能为空");
        }
        if (apiKey == null || apiKey.isBlank()) {
            throw new WebSearchException("联网搜索未配置：请设置环境变量 BOCHA_API_KEY");
        }
        int safeCount = Math.max(1, Math.min(count, MAX_COUNT));

        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("query", keyword);
        payload.put("count", safeCount);
        payload.put("summary", true);
        payload.put("freshness", "noLimit");

        try {
            String requestBody = objectMapper.writeValueAsString(payload);
            HttpRequest request = HttpRequest.newBuilder(URI.create(ENDPOINT))
                    .timeout(REQUEST_TIMEOUT)
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(requestBody, StandardCharsets.UTF_8))
                    .build();

            HttpResponse<String> response = httpClient.send(
                    request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));

            if (response.statusCode() != 200) {
                throw new WebSearchException("搜索服务返回异常：HTTP " + response.statusCode());
            }
            return parse(response.body());
        } catch (WebSearchException e) {
            throw e;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new WebSearchException("联网搜索被中断");
        } catch (Exception e) {
            throw new WebSearchException("联网搜索失败：" + e.getMessage());
        }
    }

    private List<WebSearchResult> parse(String json) throws Exception {
        JsonNode root = objectMapper.readTree(json);
        JsonNode code = root.path("code");
        if (!"200".equals(code.asText())) {
            String message = root.path("msg").asText("").trim();
            throw new WebSearchException("搜索服务返回错误："
                    + (message.isEmpty() ? "code=" + code.asText() : message));
        }

        JsonNode values = root.path("data").path("webPages").path("value");
        List<WebSearchResult> results = new ArrayList<>();
        if (!values.isArray()) {
            return results;
        }

        for (JsonNode node : values) {
            String url = node.path("url").asText("").trim();
            if (url.isEmpty()) {
                continue;
            }
            String title = node.path("name").asText("").trim();
            String snippet = node.path("snippet").asText("").trim();
            if (snippet.isEmpty()) {
                snippet = node.path("summary").asText("").trim();
            }
            results.add(new WebSearchResult(
                    title.isEmpty() ? url : title,
                    url,
                    truncate(snippet, MAX_SNIPPET_LENGTH),
                    node.path("siteName").asText("").trim(),
                    node.path("datePublished").asText("").trim()));
        }
        return results;
    }

    private static String truncate(String text, int maxLength) {
        if (text == null) {
            return "";
        }
        String normalized = text.replaceAll("\\s+", " ").trim();
        if (normalized.length() <= maxLength) {
            return normalized;
        }
        return normalized.substring(0, maxLength) + "…";
    }
}
