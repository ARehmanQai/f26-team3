<#include "/shared/customer-nav.ftlh">

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Profile</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>


<body class="d-flex flex-column min-vh-100">
    <main class="flex-grow-1">



    <div class="container mt-5 profile-header">
    <h1 class="text-center">Manage Your Profile</h1>
    <p class="text-center"> Update your account information. </p>
    </div>



    <#if successMessage??>
    <div class="alert alert-success text-center" role="alert">
        ${successMessage}
    </div>
    </#if>

    <#if errorMessage??>
    <div class="alert alert-danger" role="alert">
        ${errorMessage}
    </div>
</#if>

<#if successMessage??>
    <div class="alert alert-success" role="alert">
        ${successMessage}
    </div>
</#if>
    <div class="container mt-4">
<form class="profile-container" method="post" action="/customer/profile">

    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

    <div class="mb-3">
        <label for="fullName" class="form-label">Change Your Full Name</label>
        <input
            type="text"
            class="form-control"
            id="fullName"
            name="name"
            value="${customer.name}"
            required>
    </div>

    <div class="mb-3">
        <label for="email" class="form-label">Change Your Email Address</label>
        <input
            type="email"
            class="form-control"
            id="email"
            name="email"
            value="${customer.email}"
            required>
    </div>

    <div class="mb-3">
        <label for="phoneNumber" class="form-label">Change Your Phone Number</label>
        <input
            type="tel"
            class="form-control"
            id="phoneNumber"
            name="phoneNumber"
            value="${customer.phoneNumber}"
            required>
    </div>

    <div class="mb-3">
        <label for="newPassword" class="form-label">Change Your Password</label>
        <input
            type="password"
            class="form-control"
            id="newPassword"
            name="password"
            placeholder="Leave blank to keep your current password">
    </div>

    <button type="submit" class="btn event-button">Save Changes</button>

</form>

<div style="text-align: center;">
<a href="/customer/dashboard" class="btn event-button">
    Back to Dashboard
</a>
</div>
</div>
</main>

    
<#include "/shared/footer.ftlh">
</body>


</html>