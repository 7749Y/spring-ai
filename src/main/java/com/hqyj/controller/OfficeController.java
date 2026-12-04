package com.hqyj.controller;

import com.hqyj.service.EmailAuthService;
import com.hqyj.service.OfficeAgentService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;
import reactor.core.publisher.Flux;

import java.util.Map;

@RestController
@RequestMapping("/office")
public class OfficeController {

    private final OfficeAgentService officeAgentService;
    private final EmailAuthService emailAuthService;

    public OfficeController(OfficeAgentService officeAgentService,
                            EmailAuthService emailAuthService) {
        this.officeAgentService = officeAgentService;
        this.emailAuthService = emailAuthService;
    }

    @GetMapping(value = "/chat", produces = "text/event-stream;charset=UTF-8")
    public Flux<String> chat(
            @RequestParam String msg,
            @RequestHeader(value = "token", required = false) String token) {

        Map<String, Object> current = emailAuthService.me(token);
        if (!Boolean.TRUE.equals(current.get("success"))) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "未登录或登录已过期");
        }
        String userId = String.valueOf(current.get("userId"));
        return officeAgentService.chat(msg, userId);
    }
}