package f2_Team3.Event.Crew.config;


import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.core.userdetails.UserDetailsService;

@Configuration 
public class SecurityConfig {

    @Bean
    public AuthenticationProvider authenticationProvider(
        UserDetailsService userDetailsService,
        PasswordEncoder passwordEncoder) {


            DaoAuthenticationProvider provider = new DaoAuthenticationProvider(userDetailsService);
            provider.setPasswordEncoder(passwordEncoder);


            return provider;
    }

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http, UserDetailsService userDetailsService, PasswordEncoder passwordEncoder) throws Exception {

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

             .authenticationProvider(authenticationProvider(userDetailsService, passwordEncoder))


            .formLogin(form -> form
                .loginPage("/login")
                .defaultSuccessUrl("/customer/dashboard", true)
                .permitAll()
            )
            .logout(logout -> logout
                .permitAll()
            );


        return http.build();
    }
}


