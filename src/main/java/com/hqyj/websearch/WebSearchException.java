package com.hqyj.websearch;

/**
 * 联网搜索业务异常：配置缺失、上游服务异常、参数不合法等。
 */
public class WebSearchException extends RuntimeException {

    public WebSearchException(String message) {
        super(message);
    }
}
