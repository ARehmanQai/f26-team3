  <nav class="navbar navbar-expand-lg bg-ec-light-blue">
        <div class="container-fluid d-flex">
            <a class="navbar-brand link-light fw-bold" href="/">
                <img src="/logo.png" alt="Event Crew Logo" width="75" height="34">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="customernavbarNav">
                <ul class="navbar-nav ms-auto ">



                    <li class="nav-item">
                        <a class="nav-link nav-button" href="/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-button" href="/customer/dashboard">Dashboard</a>
                     </li>

                    <li class="nav-item">
                        <a class="nav-link nav-button" href="#">Browse Providers</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link nav-button" href="/customer/services">Services</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-button" href="/customer/profile">Manage Profile</a>
                    </li>

                    <li class="nav-item">
                    <form action="/logout" method="post" class="m-0">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                    <button type="submit" class="nav-link nav-button border-0 bg-transparent">
                        Log Out
                    </button>

    
                    </form>
                    </li>


                </ul>
            </div>
        </div>
    </nav>