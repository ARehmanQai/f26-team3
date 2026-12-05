<#include "/shared/nav.ftlh">
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">

</head>

<body class="d-flex flex-column min-vh-100">

    <main class="flex-grow-1">

    <div class="container">
        <div class="login-container">

            <h1 class="text-center">
                Welcome Back to Event Crew
            </h1>

            <p class="text-center text-muted">
                Sign in to your account to manage your events
            </p>

            <form action="/login" method="POST">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

                <#if RequestParameters.error??>

                <div class="alert alert-danger">  
                    Invalid email or password. Please try again.
                </div>
                </#if>

                <#if RequestParameters.logout??>
                <div class="alert alert-success">
                    You have successfully logged out.
                </div>
                </#if>

                <div class="mb-3">

                    <label for="email" class="form-label">
                        Email Address
                    </label>

                    <input type="email" class="form-control" id="email" name="username" placeholder="you@example.com" required>

                </div>

                <div class="mb-3">

                    <label for="password" class="form-label">
                        Password
                    </label>

                    <input type="password" class="form-control" name="password" id="password" required>
                </div>


                <button type="submit" class="btn login-button w-100">

                    Sign In as Customer

                </button>

                <p class="text-center mt-4">

                    Are you a provider?

                    <a href="provider/login.html">
                        Sign in here

                    </a>
                </p>

            </form>

            <p class="text-center mt-4">

                Don't have an account?

                <a href="/register">
                    Sign up here
                </a>

            </p>

        </div>

    </div>

    </main>

<#include "/shared/footer.ftlh">

</body>


</html>