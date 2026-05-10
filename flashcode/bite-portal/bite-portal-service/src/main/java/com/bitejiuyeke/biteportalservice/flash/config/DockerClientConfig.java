package com.bitejiuyeke.biteportalservice.flash.config;

import com.bitejiuyeke.bitecommondomain.exception.ServiceException;
import com.github.dockerjava.api.DockerClient;
import com.github.dockerjava.api.model.Container;
import com.github.dockerjava.core.DefaultDockerClientConfig;
import com.github.dockerjava.core.DockerClientBuilder;
import com.github.dockerjava.netty.NettyDockerCmdExecFactory;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.List;

@Slf4j
@Configuration
public class DockerClientConfig {

    @Value("${docker.host}")
    private String dockerHost;

    @Value("${docker.cert-path}")
    private String dockerCertPath;

    @Bean
    public DockerClient dockerClient() {
        String host = normalizeDockerValue(dockerHost);
        String certPath = StringUtils.trimToNull(dockerCertPath);
        log.info("Docker host: {}", host);
        if (StringUtils.isBlank(host)) {
            throw new ServiceException("Docker host is not set");
        }
        System.setProperty("DOCKER_HOST", host);

        DefaultDockerClientConfig.Builder builder = DefaultDockerClientConfig.createDefaultConfigBuilder()
                .withDockerHost(host)
                .withDockerTlsVerify(StringUtils.isNotBlank(certPath));
        if (StringUtils.isNotBlank(certPath)) {
            builder.withDockerCertPath(certPath);
        }
        DefaultDockerClientConfig clientConfig = builder.build();
        return DockerClientBuilder
                .getInstance(clientConfig)
                .withDockerCmdExecFactory(new NettyDockerCmdExecFactory())
                .build();
    }

    private String normalizeDockerValue(String value) {
        if (value == null) {
            return null;
        }
        return value.replaceAll("[\\p{Z}\\s]+", "");
    }
}
