<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Availability - Event Crew</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body class="d-flex flex-column min-vh-100">
<#include "/shared/nav.ftlh">

<main class="container py-4 flex-grow-1">
    <header class="bookings-header text-center my-4">
        <h1>Manage Availability</h1>
        <p class="lead">
            Add the appointment times customers can choose when booking any of your services.
        </p>
    </header>

    <#if successMessage??>
        <div class="alert alert-success" role="status">${successMessage}</div>
    </#if>
    <#if errorMessage??>
        <div class="alert alert-danger" role="alert">${errorMessage}</div>
    </#if>

    <section class="card mb-5">
        <div class="card-body p-4">
            <h2 class="bookings-title h3">Add Available Time</h2>
            <form method="post" action="/provider/timeslots">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                <div class="row g-3 align-items-end">
                    <div class="col-md-5">
                        <label class="form-label" for="slotStart">Start time</label>
                        <input class="form-control" id="slotStart" name="startTime"
                               type="datetime-local" required>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label" for="slotEnd">End time</label>
                        <input class="form-control" id="slotEnd" name="endTime"
                               type="datetime-local" required>
                    </div>
                    <div class="col-md-2">
                        <button class="btn event-button w-100" type="submit">Add Time</button>
                    </div>
                </div>
            </form>
            <p class="text-muted mt-3 mb-0">
                Each time window can be booked once. Overlapping windows are not allowed.
            </p>
        </div>
    </section>

    <section class="mb-5">
        <h2 class="bookings-title h3">Times Customers Can Book</h2>
        <#if availabilitySlots?has_content>
            <div class="list-group">
                <#list availabilitySlots as slot>
                    <div class="list-group-item d-flex justify-content-between align-items-center">
                        <span>${slot.date} · ${slot.startTime} – ${slot.endTime}</span>
                        <span class="badge provider-status">Available</span>
                    </div>
                </#list>
            </div>
        <#else>
            <div class="card">
                <div class="card-body text-muted">
                    No future times are available. Add a time window above to let customers book.
                </div>
            </div>
        </#if>
    </section>

    <div class="d-flex flex-wrap justify-content-center gap-2">
        <a href="/provider/bookings" class="btn event-button">View Bookings</a>
        <a href="/provider/dashboard" class="btn btn-outline-secondary">Provider Dashboard</a>
    </div>
</main>

<#include "/shared/footer.ftlh">
</body>
</html>
