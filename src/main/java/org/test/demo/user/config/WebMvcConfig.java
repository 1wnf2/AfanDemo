package org.test.demo.user.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * WebMvc配置类，配置静态资源映射
 */
@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    /**
     * 配置静态资源访问路径
     * 映射 /resources/** 路径到 webapp/resources/ 目录
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 优先映射自定义静态资源路径，避免与默认路径冲突
        registry.addResourceHandler("/resources/**")
                .addResourceLocations("/resources/") // 对应webapp/resources/目录
                .setCachePeriod(3600); // 缓存时间，可选配置
    }
}