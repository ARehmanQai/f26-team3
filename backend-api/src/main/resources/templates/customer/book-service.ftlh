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


<form action="/customer/services/${service.id}/book" method="POST">
    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

<div class="container mt-4"> 
    <h1>Book A Service</h1> 
    <p>Welcome, ${customer.name}! Review the service details and choose an appointment.</p>

    <#if errorMessage??>
        <div class="alert alert-warning" role="alert">${errorMessage}</div>
    </#if>

    <div class="row mt-4">  
        <div class="col-md-6 col-lg-4 mb-4"> <div class="card h-100"> 
            <div class="card-body"> 
                <h5 class="card-title">${service.name}</h5> 
                <p class="card-text">${service.description}</p> 
                <p><strong>Category:</strong> ${service.category}</p> 
                <p><strong>Price:</strong> $${service.price}</p> 
                <p><strong>Duration:</strong> ${service.duration} minutes</p> 

    
            
            </div> 
        </div> 

    </div> 
</div> 

<div class="mt-4">
    <h3>Select an Appointment</h3>
    <p>Choose one of the future times made available by this service's provider.</p>

    <#if timeSlots?has_content>
        <div class="list-group">
            <#list timeSlots as slot>
                <label class="list-group-item">
                    <input type="radio"
                           name="timeSlotId"
                           value="${slot.id}"
                           required>

                    <strong>${slot.date}</strong>
                        <br>
                        ${slot.startTime} - ${slot.endTime}
                    </label>
            </#list>
        </div>
    <#else>
        <p>No appointment times are currently listed for this provider.</p>
    </#if>
</div>

<div class="mt-4">
        <h3>Event Details</h3>

        <div class="mb-3">
            <label for="location" class="form-label">Event Location</label>
            <input type="text"
                   class="form-control"
                   id="location"
                   name="location"
                   placeholder="Enter the event address or location"
                   required>
        </div>

        <div class="mb-3">
            <label for="notes" class="form-label">Additional Notes</label>
            <textarea class="form-control"
                      id="notes"
                      name="notes"
                      rows="4"
                      placeholder="Provide any additional details about your event"
                      required></textarea>
        </div>
    </div>

<#if timeSlots?has_content>
    <button type="submit" class="btn event-button">
        Confirm Booking
    </button>
<#else>
    <button type="button" class="btn btn-secondary" disabled>
        No Available Appointments
    </button>
</#if>

</form>

<a href="/customer/services" class="btn event-button"> Browse Services </a> 
</div>
</main>


<#include "/shared/footer.ftlh">

</body>
</html>