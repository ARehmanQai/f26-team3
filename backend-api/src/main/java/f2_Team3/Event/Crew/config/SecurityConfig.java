package f2_Team3.Event.Crew.config;


import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration 
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {

        http
            .authorizeHttpRequests(auth -> auth

                .requestMatchers("/", "/login", "/register").permitAll()
                .requestMatchers("/customer/services/**").permitAll()

                .requestMatchers(HttpMethod.POST, "/api/customers").permitAll()

                .requestMatchers("/customer/profile/**").authenticated()
                .requestMatchers("/customer/dashboard/**").authenticated()

                .requestMatchers("/api/customers/**").authenticated()

                .anyRequest().permitAll()
            )
            .formLogin(form -> form
                .permitAll()
            )
            .logout(logout -> logout
                .permitAll()
            );

        return http.build();
    }
}


