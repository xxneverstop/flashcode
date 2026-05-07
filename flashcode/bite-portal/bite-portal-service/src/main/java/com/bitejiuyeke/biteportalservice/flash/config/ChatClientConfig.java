package com.bitejiuyeke.biteportalservice.flash.config;

import com.alibaba.cloud.ai.dashscope.chat.DashScopeChatOptions;
import com.bitejiuyeke.biteportalservice.flash.advisor.TokenUsageAdvisor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.advisor.MessageChatMemoryAdvisor;
import org.springframework.ai.chat.client.advisor.SimpleLoggerAdvisor;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.ai.tool.ToolCallbackProvider;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.List;

@Configuration
public class ChatClientConfig {

    @Bean("chatClient")
    public ChatClient chatClient(ChatModel chatModel, RedisDbChatMemoryConfig chatMemory,
                                 List<ToolCallbackProvider> toolCallbackProviders,
                                 TokenUsageAdvisor tokenUsageAdvisor) {
        MessageChatMemoryAdvisor chatMemoryAdvisor = MessageChatMemoryAdvisor.builder(chatMemory).build();
        ChatClient.Builder builder = ChatClient.builder(chatModel)
                .defaultAdvisors(chatMemoryAdvisor, new SimpleLoggerAdvisor(), tokenUsageAdvisor)
                .defaultOptions(
                        DashScopeChatOptions.builder()
                                .withTopP(0.7)
                                .withEnableThinking(true)
                                .build()
                );
        for (ToolCallbackProvider toolCallbackProvider : toolCallbackProviders) {
            builder.defaultToolCallbacks(toolCallbackProvider);
        }
        return builder.build();
    }
}
