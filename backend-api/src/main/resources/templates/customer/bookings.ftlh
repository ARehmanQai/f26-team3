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
    <h1>Browse Available Services</h1> 
    <#if customer??>
        <p>Welcome, ${customer.name}!</p>
    <#else>
        <p>Browse our available event services below.</p>
</#if>

    <div class="row mt-4"> 
        <#if services?has_content> <#list services as service> 
        <div class="col-md-6 col-lg-4 mb-4"> <div class="card h-100"> 
            <div class="card-body"> 
                <h5 class="card-title">${service.name}</h5> 
                <p class="card-text">${service.description}</p> 
                <p><strong>Category:</strong> ${service.category}</p> 
                <p><strong>Price:</strong> $${service.price}</p> 
                <p><strong>Duration:</strong> ${service.duration} minutes</p> 

                 <a href="/customer/services/${service.id}/book" class="btn event-button">
                Book Service
            </a>

            </div> 
        </div> 

    </div> 
    </#list>

    <#else> 
    <div class="col-12"> 
        <p>No available services were found.</p> 
    </div> 
    </#if> 
</div> 
<a href="/customer/dashboard" class="btn event-button"> Back to Dashboard </a> 
</div>
</main>


<#include "/shared/footer.ftlh">

</body>
</html>
