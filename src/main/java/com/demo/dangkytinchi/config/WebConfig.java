package com.demo.dangkytinchi.config;


import javax.sql.DataSource;
import org.springframework.context.annotation.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.web.servlet.config.annotation.*;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
@EnableWebMvc
@ComponentScan("com.demo")
public class WebConfig implements WebMvcConfigurer {
    
    @Bean
    public InternalResourceViewResolver viewResolver(){

        InternalResourceViewResolver resolver
            = new InternalResourceViewResolver();

        resolver.setPrefix(
            "/WEB-INF/views/"
        );

        resolver.setSuffix(
            ".jsp"
        );

        return resolver;
    }
    
    @Override
        public void addResourceHandlers(
            ResourceHandlerRegistry registry
            ){

            registry
            .addResourceHandler(
            "/assets_user/**"
            )

            .addResourceLocations(
            "/assets_user/"
            );
            
            registry
            .addResourceHandler(
            "/assets/**"
            )

            .addResourceLocations(
            "/assets/"
            );

        }
    @Bean
    public DataSource dataSource() {
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
        dataSource.setUrl("jdbc:mysql://localhost:3306/course_reg?useSSL=false&serverTimezone=UTC");
        dataSource.setUsername("root");
        dataSource.setPassword("123456");     
        return dataSource;
    }

    @Bean
    public JdbcTemplate jdbcTemplate(DataSource dataSource) {
        return new JdbcTemplate(dataSource);
    }
}