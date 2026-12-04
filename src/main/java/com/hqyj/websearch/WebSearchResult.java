package com.hqyj.websearch;

/**
 * 单条网页搜索结果。
 *
 * @param title         网页标题
 * @param url           网页地址（来源）
 * @param snippet       摘要（已截断）
 * @param siteName      站点名称
 * @param datePublished 发布时间（可能为空）
 */
public record WebSearchResult(
        String title,
        String url,
        String snippet,
        String siteName,
        String datePublished) {
}
