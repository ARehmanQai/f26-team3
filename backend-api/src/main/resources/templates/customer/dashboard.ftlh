<#include "/shared/customer-nav.ftlh">
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DashBoard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <main class="flex-grow-1">

    <div class = "container mt-5 text-center dashboard-header">
        <h1> Welcome Back,  ${customer.name} </h1>
        <p class = "lead"> What would you like to do? </p>
    </div>

    <#if successMessage??>
        <div class="alert alert-success" role="alert">
            ${successMessage}
        </div>
    </#if>

    <div class="container mt-5 pt-4">
    <div class="row g-4">

        <!-- Browse Services -->
        <div class="col-md-4">
            <div class="card h-100 text-center">
                <div class="card-body p-4">
                <i class = "bi bi-search fs-1 event-icons"></i>
                    <h2 class="card-title">Browse Services</h2>
                    <p class="card-text">
                        Find event professionals and services for your event.
                    </p>
                    <a href="/customer/services" class="btn event-button">
                        Browse Services
                    </a>
                </div>
            </div>
        </div>

        <!-- My Booked Services -->
        <div class="col-md-4">
            <div class="card h-100 text-center">
                <div class="card-body p-4">
                <i class="bi bi-calendar-check-fill fs-1 event-icons"></i>
                    <h2 class="card-title">My Booked Services</h2>
                    <p class="card-text">
                        View and manage the services you have booked.
                    </p>
                    <a href= "/customer/bookings" class="btn event-button">
                        View Bookings
                    </a>
                </div>
            </div>
        </div>

        <!-- Manage Profile -->
        <div class="col-md-4">
            <div class="card h-100 text-center">
                <div class="card-body p-4">
                <i class="bi bi-person-fill fs-1 event-icons"></i>
                    <h2 class="card-title">Manage Profile</h2>
                    <p class="card-text">
                        Update your account information.
                    </p>
                    <a href="/customer/profile" class="btn event-button"">
                        Manage Profile
                    </a>
                </div>
            </div>
        </div>
        </div>
        </div>

    <div class="text-center mt-4 mb-4">
    <a href="/login" class="btn btn-outline-primary">
        <i class="bi bi-box-arrow-right"></i> Sign Out
    </a>
</div>
</main>


<#include "/shared/footer.ftlh">
    
</body>




</html>