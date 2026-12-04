<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Signup</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="styles.css">


</head>



<body>

     <nav class="navbar navbar-expand-lg bg-ec-light-blue">
        <div class="container-fluid d-flex">
            <a class="navbar-brand link-light fw-bold" href="home.html">
                <img src="resources/logo.png" alt="Event Crew Logo" width="75" height="34">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto ">



                    <li class="nav-item">
                        <a class="nav-link nav-button" aria-current="page" href="#"> Browse Provider</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-button" href="provider/signup.html">Become a provider</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-button" href="#">Services</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link signup-button" href="signup.html">Sign Up</a>
                    </li>

    
                    </form>
                    </li>


                </ul>
            </div>
        </div>
    </nav>

    <div class="container">

    <div class="signup-container">
        <h1 class="signup-title">Event Crew</h1>
        <h2>Create Your Customer Account.</h2>

        <form  id="signupForm" action="/api/customers" method="POST">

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
                <a href="login.html">Log In</a>
      </p>

      <p class="text-center">
                Are you a provider?
                <a href="provider/register.html">Sign up as a provider</a>
     </p>        


    </div>
    </div>




</body>

<footer class="text-white bg-ec-light-blue py-4 mt-5">
    <div class="container-fluid">
        <div class="row px-3 align-items-center justify-content-center text-center gap-lg-0 gap-3">
            <a class="navbar-brand link-light fw-bold col-lg-2 col-10" href="home.html">
                <img src="resources/logo.png" alt="Event Crew Logo" width="75" height="34">
            </a>
            <p class="mb-0 ec-dark-blue text-center col-lg-8 col-10">© 2026 Event Crew Limited.</p>
            <ul class="list-unstyled d-flex col-lg-2 col-10 gap-3 mb-0 justify-content-center">
                <li>
                    <a href="#">
                        <i class="bi bi-tiktok"></i>
                    </a>
                </li>

                <li>
                    <a href="#">
                        <i class="bi bi-instagram"></i>
                    </a>
                </li>

                <li>
                    <a href="#">
                        <i class="bi bi-linkedin"></i>
                    </a>
                </li>

                <li>
                    <a href="#">
                        <i class="bi bi-facebook"></i>
                    </a>
                </li>

                <li>
                    <a href="#">
                        <i class="bi bi-pinterest"></i>
                    </a>
                </li>

                <li>
                    <a href="#">
                        <i class="bi bi-twitter-x"></i>
                    </a>
                </li>
            </ul>

        </div>
    </div>
</footer>

</html>