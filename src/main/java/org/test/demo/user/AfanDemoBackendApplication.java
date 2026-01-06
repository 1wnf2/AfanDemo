package org.test.demo.user;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.EnableAspectJAutoProxy;
import org.springframework.context.annotation.ImportResource;
import org.springframework.scheduling.annotation.EnableAsync;


@EnableAsync
@EnableAspectJAutoProxy(exposeProxy = true)
@SpringBootApplication
@ImportResource("classpath:applicationContext.xml")
public class AfanDemoBackendApplication {

    public static void main(String[] args) {
        SpringApplication.run(AfanDemoBackendApplication.class, args);
    }
}
