package com.bitejiuyeke.bitegiteemcpserver.test;

import com.bitejiuyeke.bitegiteemcpserver.domain.FileInfoDTO;
import com.bitejiuyeke.bitegiteemcpserver.service.GiteeService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/test/gitee")
@RequiredArgsConstructor
public class GiteeTestController {

    private final GiteeService giteeService;

    @PostMapping("/commit")
    public String testCommit() throws Exception {
        FileInfoDTO file = new FileInfoDTO();
        file.setFilePath("./hello.txt");
        file.setContent("hello from mcp server");

        return giteeService.commitFile(
                "honortech",
                "flash-app-code",
                "master",
                "test: commit from mcp server",
                List.of(file)
        );
    }
}
