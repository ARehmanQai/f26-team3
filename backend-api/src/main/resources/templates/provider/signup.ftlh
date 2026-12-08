<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Sign Up - Event Crew</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body class="d-flex flex-column min-vh-100">
<#include "/shared/nav.ftlh">

<main class="flex-grow-1">
    <div class="container-fluid form-container">
        <div class="row justify-content-end align-items-center px-3 px-lg-5">
            <section class="pr-signup-container col-lg-5 col-11">
                <h1 class="signup-title">Event Crew</h1>
                <h2 class="h4 mb-1">Sign Up as a Provider</h2>
                <hr>

                <#if formError??>
                    <div class="alert alert-danger" role="alert">${formError}</div>
                </#if>
                <#if errorMessage??>
                    <div class="alert alert-danger" role="alert">${errorMessage}</div>
                </#if>

                <form method="post" action="/provider/signup">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

                    <fieldset class="mb-3">
                        <legend class="form-label fs-6">
                            Are you a provider company or independent provider?
                        </legend>
                        <div class="d-flex flex-column flex-sm-row gap-3">
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="providerType"
                                       id="provider-company" value="company" required
                                       <#if provider.providerType?? && provider.providerType == "company">checked</#if>>
                                <label class="form-check-label" for="provider-company">Provider Company</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="providerType"
                                       id="independent-provider" value="independent"
                                       <#if provider.providerType?? && provider.providerType == "independent">checked</#if>>
                                <label class="form-check-label" for="independent-provider">
                                    Independent Provider
                                </label>
                            </div>
                        </div>
                    </fieldset>

                    <div class="mb-3">
                        <label for="name" class="form-label">Name</label>
                        <input type="text" class="form-control" id="name" name="name"
                               placeholder="Enter Name" value="${provider.name!}" required>
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email" class="form-control" id="email" name="email"
                               placeholder="abc@gmail.com" value="${provider.email!}" required>
                    </div>

                    <div class="mb-3">
                        <label for="serviceType" class="form-label">Service Type</label>
                        <select class="form-select" id="serviceType" name="serviceType" required>
                            <option value="" disabled
                                    <#if !provider.serviceType??>selected</#if>>Select a service</option>
                            <option value="Catering"
                                    <#if provider.serviceType?? && provider.serviceType == "Catering">selected</#if>>
                                Catering
                            </option>
                            <option value="Photography"
                                    <#if provider.serviceType?? && provider.serviceType == "Photography">selected</#if>>
                                Photography
                            </option>
                            <option value="DJ / Music"
                                    <#if provider.serviceType?? && provider.serviceType == "DJ / Music">selected</#if>>
                                DJ / Music
                            </option>
                            <option value="Event Decoration"
                                    <#if provider.serviceType?? && provider.serviceType == "Event Decoration">selected</#if>>
                                Event Decoration
                            </option>
                            <option value="Security"
                                    <#if provider.serviceType?? && provider.serviceType == "Security">selected</#if>>
                                Security
                            </option>
                            <option value="Venue"
                                    <#if provider.serviceType?? && provider.serviceType == "Venue">selected</#if>>
                                Venue
                            </option>
                            <option value="Other"
                                    <#if provider.serviceType?? && provider.serviceType == "Other">selected</#if>>
                                Other
                            </option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="phoneNumber" class="form-label">Phone Number</label>
                        <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber"
                               placeholder="Enter phone number" value="${provider.phoneNumber!}" required>
                    </div>

                    <div class="mb-3">
                        <label for="serviceArea" class="form-label">Service Area</label>
                        <input type="text" class="form-control" id="serviceArea" name="serviceArea"
                               placeholder="e.g. Greensboro, NC" value="${provider.serviceArea!}" required>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="Enter Password" autocomplete="new-password" required>
                    </div>

                    <div class="mb-3">
                        <label for="passwordConfirmation" class="form-label">Confirm Password</label>
                        <input type="password" class="form-control" id="passwordConfirmation"
                               name="passwordConfirmation" placeholder="Enter Password Again to Confirm"
                               autocomplete="new-password" required>
                    </div>

                    <button type="submit" class="btn signup-button w-100">Create Account</button>
                </form>

                <p class="text-center mt-3 mb-1">
                    Already have an account? <a href="/provider/login">Log In</a>
                </p>
                <p class="text-center mb-0">
                    Are you a regular user? <a href="/register">Sign up here</a>
                </p>
            </section>
        </div>
    </div>
</main>

<#include "/shared/footer.ftlh">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const companyRadio = document.getElementById("provider-company");
    const independentRadio = document.getElementById("independent-provider");
    const nameInput = document.getElementById("name");

    companyRadio.addEventListener("change", function () {
        nameInput.placeholder = "Enter Company Name as Registered";
    });

    independentRadio.addEventListener("change", function () {
        nameInput.placeholder = "Enter Full Name";
    });
</script>
</body>
</html>
