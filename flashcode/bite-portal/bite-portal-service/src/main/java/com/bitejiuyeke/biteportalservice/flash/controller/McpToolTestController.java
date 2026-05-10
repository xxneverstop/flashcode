package com.bitejiuyeke.biteportalservice.flash.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import static org.springframework.ai.chat.memory.ChatMemory.CONVERSATION_ID;

@RestController
@RequestMapping("/test/mcp")
@RequiredArgsConstructor
public class McpToolTestController {

    @Autowired
    private final ChatClient chatClient;

    @PostMapping("/commit")
    public String testCommit() {
        String prompt = """
            请调用工具 commitFile，把下面文件提交到 Gitee。

            owner: honortech
            repo: flash-app-code
            branch: master
            message: test: commit from portal mcp client

            files:
            - filePath: mcp-test/from-portal.html
              content: <h1>Hello from portal MCP Client</h1>
            """;

        return chatClient.prompt(prompt)
                .advisors(a -> a.param("chat_memory_conversation_id", "1"))
                .call()
                .content();
    }


    @PostMapping("/commit-app")
    public String commitApp(@RequestParam Long appId) {
        String prompt = """
            请调用 commitFile 工具，把应用代码提交到 Gitee。

            owner: honortech
            repo: flash-app-code
            branch: master
            message: test: commit app %s from portal mcp client

            files:
            - filePath: %s/index.html
              content: <h1>旅游博客测试页面</h1><p>Hello Travel Blog</p>
            """.formatted(appId, appId);

        return chatClient.prompt(prompt)
                .advisors(a -> a.param(CONVERSATION_ID, String.valueOf(appId)))
                .call()
                .content();
    }
}
