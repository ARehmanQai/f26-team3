<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booked Services - Event Crew</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body class="d-flex flex-column min-vh-100">
<#include "/shared/nav.ftlh">

<main class="container py-4 flex-grow-1">
    <header class="bookings-header text-center my-4">
        <h1>Booked Services</h1>
        <p class="lead">Review customer bookings and make new appointment times available.</p>
    </header>

    <#if successMessage??>
        <div class="alert alert-success" role="status">${successMessage}</div>
    </#if>
    <#if errorMessage??>
        <div class="alert alert-danger" role="alert">${errorMessage}</div>
    </#if>

    <section class="card mb-5">
        <div class="card-body p-4">
            <h2 class="bookings-title h3">Make Time Available</h2>
            <p>Add a future appointment window for customers to book one of your services.</p>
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

            <#if availabilitySlots?has_content>
                <h3 class="h5 mt-4">Available appointment times</h3>
                <div class="list-group">
                    <#list availabilitySlots as slot>
                        <div class="list-group-item d-flex justify-content-between align-items-center">
                            <span>${slot.date} · ${slot.startTime} – ${slot.endTime}</span>
                            <span class="badge provider-status">Available</span>
                        </div>
                    </#list>
                </div>
            <#else>
                <p class="text-muted mt-3 mb-0">You have no future appointment times available.</p>
            </#if>
        </div>
    </section>

    <section class="mb-5">
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-3">
            <div>
                <h2 class="bookings-title mb-1">Upcoming Services</h2>
                <p class="text-muted mb-0">Services that have not yet been completed.</p>
            </div>
        </div>
        <#if upcomingBookings?has_content>
            <div class="row g-3">
                <#list upcomingBookings as booking>
                    <div class="col-lg-6">
                        <article class="card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between gap-3">
                                    <h3 class="h5 bookings-title">${booking.serviceName}</h3>
                                    <span class="badge provider-status">${booking.status}</span>
                                </div>
                                <p class="mb-1"><strong>Customer:</strong> ${booking.customerName}</p>
                                <p class="mb-1"><strong>Date:</strong> ${booking.dateLabel}</p>
                                <p class="mb-1"><strong>Time:</strong>
                                    ${booking.startTimeLabel} – ${booking.endTimeLabel}</p>
                                <p class="mb-1"><strong>Location:</strong> ${booking.location}</p>
                                <p class="mb-3"><strong>Booking Total:</strong> $${booking.total}</p>
                                <button class="btn event-button" type="button"
                                        data-bs-toggle="modal"
                                        data-bs-target="#bookingDetails-${booking.id}">
                                    View Details
                                </button>
                            </div>
                        </article>
                    </div>
                    <div class="modal fade" id="bookingDetails-${booking.id}" tabindex="-1"
                         aria-labelledby="bookingDetailsLabel-${booking.id}" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h2 class="modal-title fs-5" id="bookingDetailsLabel-${booking.id}">
                                        ${booking.serviceName}
                                    </h2>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"
                                            aria-label="Close"></button>
                                </div>
                                <div class="modal-body">
                                    <p><strong>Customer:</strong> ${booking.customerName}</p>
                                    <p><strong>Email:</strong> ${booking.customerEmail}</p>
                                    <p><strong>Phone:</strong> ${booking.customerPhone}</p>
                                    <p><strong>Date and time:</strong> ${booking.dateLabel},
                                        ${booking.startTimeLabel} – ${booking.endTimeLabel}</p>
                                    <p><strong>Location:</strong> ${booking.location}</p>
                                    <p><strong>Notes:</strong> ${booking.notes}</p>
                                    <p><strong>Status:</strong> ${booking.status}</p>
                                    <p class="mb-0"><strong>Booking Total:</strong> $${booking.total}</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </#list>
            </div>
        <#else>
            <div class="card"><div class="card-body text-muted">No upcoming services are booked.</div></div>
        </#if>
    </section>

    <section class="mb-4">
        <h2 class="bookings-title mb-1">Past Services</h2>
        <p class="text-muted">Services that have already been completed or cancelled.</p>
        <#if pastBookings?has_content>
            <div class="row g-3">
                <#list pastBookings as booking>
                    <div class="col-lg-6">
                        <article class="card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between gap-3">
                                    <h3 class="h5 bookings-title">${booking.serviceName}</h3>
                                    <span class="badge text-bg-secondary">${booking.status}</span>
                                </div>
                                <p class="mb-1"><strong>Customer:</strong> ${booking.customerName}</p>
                                <p class="mb-1"><strong>Date:</strong> ${booking.dateLabel}</p>
                                <p class="mb-1"><strong>Time:</strong>
                                    ${booking.startTimeLabel} – ${booking.endTimeLabel}</p>
                                <p class="mb-1"><strong>Location:</strong> ${booking.location}</p>
                                <p class="mb-3"><strong>Booking Total:</strong> $${booking.total}</p>
                                <a href="/provider/reviews" class="btn event-button">View Review</a>
                            </div>
                        </article>
                    </div>
                </#list>
            </div>
        <#else>
            <div class="card"><div class="card-body text-muted">No past services to show.</div></div>
        </#if>
    </section>
</main>

<#include "/shared/footer.ftlh">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
