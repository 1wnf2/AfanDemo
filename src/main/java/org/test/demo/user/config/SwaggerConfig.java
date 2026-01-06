package org.test.demo.user.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import springfox.documentation.builders.ApiInfoBuilder;
import springfox.documentation.builders.PathSelectors;
import springfox.documentation.builders.RequestHandlerSelectors;
import springfox.documentation.service.ApiInfo;
import springfox.documentation.service.Contact;
import springfox.documentation.spi.DocumentationType;
import springfox.documentation.spring.web.plugins.Docket;
import springfox.documentation.swagger2.annotations.EnableSwagger2;

/**
 * 传统 Spring MVC 架构的 Swagger 配置类
 * 注解必须完整，缺一不可
 */
@Configuration // 标记为 Spring 配置类
@EnableWebMvc  // 传统 Spring MVC 必需，开启 MVC 注解驱动
@EnableSwagger2 // 启用 Swagger 2.x
public class SwaggerConfig implements WebMvcConfigurer {

    /**
     * 创建 Swagger 文档实例
     */
    @Bean
    public Docket createRestApi() {
        return new Docket(DocumentationType.SWAGGER_2)
                .apiInfo(apiInfo()) // 文档基本信息
                .enable(true) // 启用 Swagger（开发环境开启，生产环境关闭）
                .select()
                // 扫描你的 Controller 包路径（必须正确，否则无接口文档）
                .apis(RequestHandlerSelectors.basePackage("org.test.demo.user.web"))
                .paths(PathSelectors.any()) // 匹配所有请求路径
                .build();
    }

    /**
     * 配置文档基本信息
     */
    private ApiInfo apiInfo() {
        return new ApiInfoBuilder()
                .title("用户模块接口文档") // 文档标题
                .version("1.0") // 版本号
                .description("传统 Spring MVC + JPA 项目的 Swagger 接口文档") // 描述
                .contact(new Contact("开发者-王小凡", "https://xxx.com", "your-email@qq.com")) // 联系人信息
                .license("Apache 2.0") // 许可证
                .licenseUrl("https://xxx.com") // 许可证地址
                .build();
    }

    /**
     * 配置静态资源处理器
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 配置Swagger静态资源
        registry.addResourceHandler("swagger-ui.html")
                .addResourceLocations("classpath:/META-INF/resources/");
        registry.addResourceHandler("/webjars/**")
                .addResourceLocations("classpath:/META-INF/resources/webjars/");
        // 配置Knife4j静态资源
        registry.addResourceHandler("doc.html")
                .addResourceLocations("classpath:/META-INF/resources/");
    }
}