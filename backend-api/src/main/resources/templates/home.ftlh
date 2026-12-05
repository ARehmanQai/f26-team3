<#if isAuthenticated>
    <#include "/shared/customer-nav.ftlh">
<#else>
    <#include "/shared/nav.ftlh">
</#if>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body  class="d-flex flex-column min-vh-100">

    <main class="flex-grow-1">
    <section class="hero-section text-center py-5">
        <div class="container">
            <h1>Find The Right Help For Your Event</h1>
            <p class="lead">
                Connect with trusted event professionals for your next event.
            </p>
            <div class="row justify-content-center mt-4">
                <div class="col-md-8">
                    <div class="input-group">
                        <input type="text" class="form-control" placeholder="What type of event are you planning?">
                        <button class="btn signup-button"> Browse Events</button>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section class="container py-5">
        <h2 class="text-center mb-4">Browse By Event Types</h2>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <i class="bi bi-heart-fill fs-1 event-icons"></i>
                        <h3 class="card-title">Weddings</h3>
                        <p class="card-text">
                            Find event professionals to help make your wedding special.
                        </p>
                        <a href="#" class="btn event-button">
                            Browse Weddings
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <i class="bi bi-balloon-fill fs-1 event-icons"></i>
                        <h3 class="card-title">Birthdays and Private Parties</h3>
                        <p class="card-text">
                            Find help for birthdays, celebrations, and private events.
                        </p>
                        <a href="#" class="btn event-button">
                            Browse Parties
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <i class="bi bi-music-note-beamed fs-1 event-icons"></i>
                        <h3 class="card-title">Festivals and Concerts</h3>
                        <p class="card-text">
                            Find help for larger events and entertainment.
                        </p>
                        <a href="#" class="btn event-button">
                            Browse Festivals
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <i class="bi bi-briefcase-fill fs-1 event-icons"></i>
                        <h3 class="card-title"> Corporate Events </h3>
                        <p class="card-text">
                            Find professionals for meetings, conferences, and corporate events.
                        </p>
                        <a href="#" class="btn event-button">
                            Browse Corporate Events
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <i class="bi bi-calendar-event-fill fs-1 event-icons"></i>
                        <h3 class="card-title">Other Events</h3>
                        <p class="card-text">
                            Find help for other event types.
                        </p>
                        <a href="#" class="btn event-button">
                            Browse Events
                        </a>
                    </div>
                </div>
            </div>


        </div>
    </section>
    </main>


<#include "/shared/footer.ftlh">

</body>


</html>