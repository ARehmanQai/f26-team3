<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Sign Up - Event Crew</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<nav class="navbar navbar-expand-lg bg-ec-light-blue">
    <div class="container-fluid">
        <a class="navbar-brand link-light fw-bold" href="/provider/signup">Event Crew</a>
        <a class="nav-link nav-button" href="/provider/signup">Become a provider</a>
    </div>
</nav>

<main class="container py-5">
    <div class="signup-container">
        <h1>Event Crew</h1>
        <h2 class="h4 text-center mb-4">Sign Up as a Provider</h2>
        <#if formError??>
            <div class="alert alert-danger" role="alert">${formError}</div>
        </#if>
        <#if errorMessage??>
            <div class="alert alert-danger" role="alert">${errorMessage}</div>
        </#if>
        <form method="post" action="/provider/signup">
            <div class="mb-3">
                <label for="providerType" class="form-label">Provider type</label>
                <select class="form-select" id="providerType" name="providerType" required>
                    <option value="">Select provider type</option>
                    <option value="company">Provider company</option>
                    <option value="independent">Independent provider</option>
                </select>
            </div>
            <div class="mb-3">
                <label for="name" class="form-label">Name</label>
                <input class="form-control" id="name" name="name" type="text" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input class="form-control" id="email" name="email" type="email" required>
            </div>
            <div class="mb-3">
                <label for="serviceType" class="form-label">Service type</label>
                <select class="form-select" id="serviceType" name="serviceType" required>
                    <option value="">Select a service</option>
                    <option value="Catering">Catering</option>
                    <option value="Photography">Photography</option>
                    <option value="DJ / Music">DJ / Music</option>
                    <option value="Event Decoration">Event Decoration</option>
                    <option value="Security">Security</option>
                    <option value="Venue">Venue</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            <div class="mb-3">
                <label for="phoneNumber" class="form-label">Phone number</label>
                <input class="form-control" id="phoneNumber" name="phoneNumber" type="tel" required>
            </div>
            <div class="mb-3">
                <label for="serviceArea" class="form-label">Service area</label>
                <input class="form-control" id="serviceArea" name="serviceArea"
                       placeholder="e.g. Greensboro, NC" required>
            </div>
            <div class="mb-3">
                <label for="experience" class="form-label">Experience</label>
                <textarea class="form-control" id="experience" name="experience" rows="3"
                          placeholder="Describe your event experience" required></textarea>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input class="form-control" id="password" name="password" type="password" required>
            </div>
            <div class="mb-3">
                <label for="passwordConfirmation" class="form-label">Confirm password</label>
                <input class="form-control" id="passwordConfirmation" name="passwordConfirmation"
                       type="password" required>
            </div>
            <button type="submit" class="btn signup-button w-100">Create Account</button>
        </form>
    </div>
</main>
</body>
</html>
