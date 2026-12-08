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


<div class="container mt-4"> 
    <h1>My Booked Services</h1> 

    <div class="row mt-4"> 
        <#if bookings?has_content> <#list bookings as booking> 
        <div class="col-md-6 col-lg-4 mb-4"> <div class="card h-100"> 
            <div class="card-body"> 
               <h5 class="card-title">${booking.service.name}</h5>
                <p class="card-text">${booking.service.description}</p>
                <p><strong>Category:</strong> ${booking.service.category}</p>
                <p><strong>Price:</strong> $${booking.service.price}</p>
                <p><strong>Duration:</strong> ${booking.service.duration} minutes</p>

                <p><strong>Booking Status:</strong> ${booking.status}</p>
                <p><strong>Location:</strong> ${booking.location}</p>

                <p><strong>Appointment Date:</strong> ${booking.date}</p>
                <p><strong>Appointment Time:</strong> ${booking.startTime} - ${booking.endTime}</p>

              <a href="/customer/services/${booking.service.id}/review" class="btn event-button">
                    Review Service
              </a>
              

            <#if booking.status == "BOOKED">
    <form action="/customer/bookings/${booking.id}/cancel" method="post"
          onsubmit="return confirm('Are you sure you want to cancel this booking?');">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
        <button type="submit" class="btn btn-danger mt-2">
            Cancel Booking
        </button>
    </form>
</#if>

            </div> 
        </div> 

    </div> 
    </#list>

    <#else> 
    <div class="col-12"> 
        <p>You haven't booked any services yet.</p> 
    </div> 
    </#if> 


</div> 
<a href="/customer/dashboard" class="btn event-button"> Back to Dashboard </a> 
</div>
</main>


<#include "/shared/footer.ftlh">

</body>
</html>
