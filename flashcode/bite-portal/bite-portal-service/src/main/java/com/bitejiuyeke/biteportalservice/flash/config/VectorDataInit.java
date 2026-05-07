package com.bitejiuyeke.biteportalservice.flash.config;

import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.ai.document.Document;
import org.springframework.ai.vectorstore.milvus.MilvusVectorStore;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Configuration;

import java.util.List;
import java.util.Map;

@Configuration
@Slf4j
public class VectorDataInit implements ApplicationRunner {

    @Autowired
    private MilvusVectorStore vectorStore;

    @Override
    public void run(ApplicationArguments args) {

        List<Document> documents = List.of(
                new Document("1", "比特就业课的课程有Java、C++、测试", Map.of(
                        "type", "course",
                        "name", "比特就业课课程介绍",
                        "company", "bit"
                )),
                new Document("2","比特就业课的老师有小宇、小李、小张", Map.of(
                        "type", "teacher",
                        "name", "比特就业课老师介绍",
                        "company", "bit"
                )),
                new Document("3","比特就业课的小宇老师擅长Java、Linux.负责Java课程讲解", Map.of(
                        "type", "teacher_detail",
                        "name", "小宇老师介绍",
                        "company", "bit"
                )),
                new Document("4","比特就业课的小李老师擅长C++、网络。负责C++课程讲解",Map.of(
                        "type", "teacher_detail",
                        "name", "小李老师介绍",
                        "company", "bit"
                )),
                new Document("5","比特就业课的小张老师擅长测试、运维负责测试课程讲解",Map.of(
                        "type", "teacher_detail",
                        "name", "小张老师介绍",
                        "company", "bit"
                ))
        );

        vectorStore.add(documents);
        log.info("Vector data initialized");
    }

}