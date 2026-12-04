package com.hqyj.service;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.memory.ChatMemory;
import org.springframework.stereotype.Service;
import reactor.core.publisher.Flux;

import java.util.Map;

@Service
public class OfficeAgentService {

    private final ChatClient chatClient;

    public OfficeAgentService(ChatClient chatClient) {
        this.chatClient = chatClient;
    }

    /**
     * 智能办公对话
     */
    public Flux<String> chat(String question, String userId) {

        return chatClient.prompt()
                .user(question)
                .advisors(advisor -> advisor
                        .param(ChatMemory.CONVERSATION_ID, userId)
                )
                .toolContext(Map.of("userId", userId))
                .stream()
                .content()
                .concatWith(Flux.just("[DONE]"));
    }
}