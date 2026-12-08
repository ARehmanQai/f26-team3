<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Login - Event Crew</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="d-flex flex-column min-vh-100">
<#include "/shared/nav.ftlh">

<main class="flex-grow-1">
    <div class="container-fluid form-container">
        <div class="row justify-content-end align-items-center px-3 px-lg-5"
             style="min-height: 100vh;">
            <section class="pr-signup-container col-lg-5 col-11">
                <h1 class="signup-title mb-2">Welcome Back to Event Crew</h1>
                <h2 class="h4 mb-1">Log back into your Provider account</h2>
                <hr>

                <#if RequestParameters.error??>
                    <div class="alert alert-danger" role="alert">
                        Invalid email or password. Please try again.
                    </div>
                </#if>

                <form action="/provider/login" method="post">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email" class="form-control" id="email" name="email"
                               placeholder="Enter your email" autocomplete="username" required>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="Enter your password" autocomplete="current-password"
                               required>
                    </div>

                    <div class="container-fluid text-center">
                        <button type="submit" class="btn signup-button w-50">Log In</button>
                    </div>
                </form>

                <p class="text-center mt-4 mb-1">
                    Create an account? <a href="/provider/signup">Sign Up</a>
                </p>
                <p class="text-center mb-0">
                    Are you a regular user? <a href="/login">Sign in here</a>
                </p>
            </section>
        </div>
    </div>
</main>

<#include "/shared/footer.ftlh">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
