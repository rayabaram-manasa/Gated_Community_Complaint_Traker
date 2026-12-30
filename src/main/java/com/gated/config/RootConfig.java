package com.gated.config;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;

@Configuration
@ComponentScan(basePackages = {
    "com.gated.builder",
    "com.gated.service",
    "com.gated.serviceImpl"
})
@Import({
    DBConfig.class,
    JpaConfig.class,
    PresidentDataInitializer.class
})
public class RootConfig {
}