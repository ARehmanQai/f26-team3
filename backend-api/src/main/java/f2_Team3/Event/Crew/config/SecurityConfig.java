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
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.web.context.SecurityContextRepository;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;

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
    public SecurityFilterChain securityFilterChain(HttpSecurity http,  AuthenticationProvider authenticationProvider, SecurityContextRepository securityContextRepository) throws Exception {

        http
            .authorizeHttpRequests(auth -> auth


                .requestMatchers("/", "/login", "/register").permitAll()
                .requestMatchers(HttpMethod.GET, "/customer/services").permitAll()
                .requestMatchers("/customer/services/*/book").authenticated()

                .requestMatchers(HttpMethod.POST, "/api/customers").permitAll()

                .requestMatchers( "/customer/profile", "/customer/profile/**", "/customer/dashboard", "/customer/dashboard/**",     "/customer/bookings",
    "/customer/bookings/**").authenticated()
                .requestMatchers("/api/customers/**").authenticated()

                .anyRequest().permitAll()
            )

             .authenticationProvider(authenticationProvider)

             .securityContext(context -> context.securityContextRepository(securityContextRepository)
)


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

    @Bean
    public AuthenticationManager authenticationManager(
        AuthenticationConfiguration configuration) throws Exception {
        return configuration.getAuthenticationManager();
    }

    @Bean
    public SecurityContextRepository securityContextRepository() {
        return new HttpSessionSecurityContextRepository();
    }
}


