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
    <h1>Book A Service</h1> 
    <p>Welcome, ${customer.name}! Review the service details and choose an appointment.</p>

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
    <p>Choose an appointment time for your service.</p>

    <#if timeSlots?has_content>
        <div class="list-group">
            <#list timeSlots as slot>
                <label class="list-group-item">
                    <input type="radio"
                           name="timeSlotId"
                           value="${slot.id}"
                           required>

                    ${slot.startTime?string("MMM d, yyyy 'at' h:mm a")}
                    -
                    ${slot.endTime?string("h:mm a")}
                </label>
            </#list>
        </div>
    <#else>
        <p>No appointment times are currently listed for this provider.</p>
    </#if>
</div>

<a href="/customer/services" class="btn event-button"> Browse Services </a> 
</div>
</main>


<#include "/shared/footer.ftlh">

</body>
</html>