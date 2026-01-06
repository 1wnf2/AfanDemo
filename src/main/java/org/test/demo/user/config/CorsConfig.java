package org.test.demo.user.config;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
/*
* 全局跨域配置
* 1. 允许任何域名使用
* 2. 允许任何头
* 3. 允许任何方法（post、get等）
* 4. 允许跨域
* 5. 可以指定域名（协议+域名+端口）
* 6. 可以指定跨域的请求头
* 7. 可以指定跨域的响应头
* 8. 可以指定预检请求的有效期
* 9. 可以指定跨域的请求头
* 10. 可以指定跨域的响应头
*
* */
@Configuration
public class CorsConfig implements WebMvcConfigurer {

    @Override
    public void addCorsMappings(CorsRegistry registry) {
        // 覆盖所有请求
        registry.addMapping("/**")
                // 允许发送 Cookie
                .allowCredentials(true)
                // 放行哪些域名（必须用 patterns，否则 * 会和 allowCredentials 冲突）
                .allowedOriginPatterns("*")
                .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS")
                .allowedHeaders("*")
                .exposedHeaders("*");
    }
}
