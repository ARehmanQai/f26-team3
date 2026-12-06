<#include "/shared/nav.ftlh">

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Signup</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">


</head>



<body class="d-flex flex-column min-vh-100">
    <main class="flex-grow-1">

    <div class="container">

    <div class="signup-container">
        <h1 class="signup-title">Event Crew</h1>
        <h2>Create Your Customer Account.</h2>

        <form action="/register" method="POST">

        <#if errorMessage??>
            <div class="alert alert-danger" role="alert">
                ${errorMessage}
            </div>
        </#if>

            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

            <div class="mb-3">
            <label for="name" class="form-label">Full Name</label>
            <input type="text" class="form-control" id="name" name="name" required>
            </div>

            <div class="mb-3">
            <label for="email" class="form-label">Email Address</label>
            <input type="email" class="form-control" id="email" name="email" required>
            </div>

            <div class="mb-3">
            <label for="phoneNumber" class="form-label">Phone Number</label>
            <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" required>
            </div>

            <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" class="form-control" id="password" name="password" required>
            </div>

            <div class="mb-3">
            <label for="confirm-password" class="form-label">Confirm Password</label>
            <input type="password" class="form-control" id="confirm-password" name="confirm-password" required>
            </div>

            <button type="submit" class="btn signup-button w-100">Create Account</button>

     </form>

      <p class="text-center mt-3">
                Already have an account?
                <a href="/login">Log In</a>
      </p>

      <p class="text-center">
                Are you a provider?
                <a href="provider/register.html">Sign up as a provider</a>
     </p>        


    </div>
    </div>
    </main>



<#include "/shared/footer.ftlh">




</body>


</html>