<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Dashboard - Event Crew</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="d-flex flex-column min-vh-100">
<#include "/shared/nav.ftlh">

<main class="flex-grow-1">
    <#if successMessage??>
        <div class="container mt-3">
            <div class="alert alert-success" role="status">${successMessage}</div>
        </div>
    </#if>
    <#if errorMessage??>
        <div class="container mt-3">
            <div class="alert alert-danger" role="alert">${errorMessage}</div>
        </div>
    </#if>

    <header class="container mt-5 text-center dashboard-header">
        <h1>Hey, ${provider.name}</h1>
        <p class="lead">What would you like to do?</p>
    </header>

    <div class="container mt-5 pt-4">
        <div class="row g-4">
            <section class="col-12 mb-2" aria-labelledby="provider-profile-title">
                <article class="card provider-preview-card">
                    <div class="card-body p-4">
                        <div class="d-flex flex-column flex-md-row justify-content-between
                                    align-items-md-center mb-3">
                            <div>
                                <h2 class="provider-name mb-1" id="provider-profile-title">
                                    ${provider.name}
                                </h2>
                                <p class="text-muted mb-2">
                                    <i class="bi bi-geo-alt-fill"></i> ${provider.serviceArea}
                                </p>
                                <p class="text-muted mb-0">
                                    ${provider.serviceType} · ${provider.providerType}
                                </p>
                            </div>
                            <span class="badge provider-status mt-3 mt-md-0">
                                <i class="bi bi-check-circle-fill"></i> Provider
                            </span>
                        </div>

                        <p class="card-text provider-description mb-2">${provider.experience!}</p>
                        <p class="text-muted mb-0">${provider.email} · ${provider.phoneNumber}</p>

                        <div class="d-flex flex-column flex-sm-row gap-2 mt-4">
                            <button type="button" class="btn event-button"
                                    data-bs-toggle="modal" data-bs-target="#editProfileModal">
                                Edit Profile
                            </button>
                        </div>
                    </div>
                </article>
            </section>

            <section class="col-lg-4 col-md-5 col-10" aria-labelledby="reviews-card-title">
                <article class="card h-100 text-center">
                    <div class="card-body p-4">
                        <i class="bi bi-star-fill fs-1 event-icons" aria-hidden="true"></i>
                        <h2 class="card-title" id="reviews-card-title">View Received Reviews</h2>
                        <p class="card-text">
                            Check and reply to the reviews you have received on your profile.
                        </p>
                        <a href="/provider/reviews" class="btn event-button">Reviews</a>
                    </div>
                </article>
            </section>

            <section class="col-lg-4 col-md-5 col-10" aria-labelledby="new-service-card-title">
                <article class="card h-100 text-center">
                    <div class="card-body p-4">
                        <i class="bi bi-plus-circle-fill fs-1 event-icons" aria-hidden="true"></i>
                        <h2 class="card-title" id="new-service-card-title">Create New Service</h2>
                        <p class="card-text">
                            Add a new service listing for customers to browse.
                        </p>
                        <button type="button" class="btn event-button"
                                data-bs-toggle="modal" data-bs-target="#newServiceModal">
                            Add a Service
                        </button>
                    </div>
                </article>
            </section>

            <section class="col-lg-4 col-md-5 col-10" aria-labelledby="bookings-card-title">
                <article class="card h-100 text-center">
                    <div class="card-body p-4">
                        <i class="bi bi-calendar-check-fill fs-1 event-icons"
                           aria-hidden="true"></i>
                        <h2 class="card-title" id="bookings-card-title">View Booked Services</h2>
                        <p class="card-text">
                            Check upcoming and completed services booked by customers.
                        </p>
                        <a href="/provider/bookings" class="btn event-button">View Bookings</a>
                    </div>
                </article>
            </section>

            <section class="col-lg-4 col-md-5 col-10" aria-labelledby="availability-card-title">
                <article class="card h-100 text-center">
                    <div class="card-body p-4">
                        <i class="bi bi-calendar-plus-fill fs-1 event-icons"
                           aria-hidden="true"></i>
                        <h2 class="card-title" id="availability-card-title">
                            Manage Availability
                        </h2>
                        <p class="card-text">
                            Set the appointment times customers can select for your services.
                        </p>
                        <a href="/provider/availability" class="btn event-button">
                            Set Available Times
                        </a>
                    </div>
                </article>
            </section>
        </div>
    </div>

    <section class="container mt-5" id="service-listings" aria-labelledby="service-listings-title">
        <div class="d-flex flex-column flex-sm-row justify-content-between
                    align-items-sm-center gap-3 mb-4">
            <div>
                <h2 class="provider-section-title mb-1" id="service-listings-title">
                    Your Service Listings
                </h2>
                <p class="text-muted mb-0">
                    Each service is listed independently and managed separately.
                </p>
            </div>
            <button type="button" class="btn event-button"
                    data-bs-toggle="modal" data-bs-target="#newServiceModal">
                <i class="bi bi-plus-circle"></i> Add a Service
            </button>
        </div>

        <#if services?size == 0>
            <div class="card mb-5">
                <div class="card-body p-4 text-center">
                    <p class="text-muted mb-0">You have not added any service listings yet.</p>
                </div>
            </div>
        <#else>
            <div class="row g-4 mb-5">
                <#list services as service>
                    <div class="col-lg-4 col-md-6">
                        <article class="card h-100 shadow-sm">
                            <div class="card-body p-4">
                                <div class="d-flex justify-content-between align-items-start gap-3 mb-2">
                                    <h3 class="provider-name h4 mb-0">${service.name}</h3>
                                    <span class="badge text-bg-light">${service.status}</span>
                                </div>
                                <p class="text-muted mb-3">${service.category}</p>
                                <p class="provider-description">${service.description}</p>
                                <p class="mb-0">
                                    <strong>$${service.price}</strong>
                                    <span class="text-muted"> · ${service.duration} minutes</span>
                                </p>
                            </div>
                            <div class="card-footer bg-white border-0 px-4 pb-4">
                                <div class="d-flex flex-wrap gap-2">
                                    <button type="button" class="btn event-button"
                                            data-bs-toggle="modal"
                                            data-bs-target="#editServiceModal${service.id}">
                                        Edit Service
                                    </button>
                                    <form method="post"
                                          action="/provider/services/${service.id}/delete"
                                          onsubmit="return confirm('Remove this service listing?');">
                                        <input type="hidden" name="${_csrf.parameterName}"
                                               value="${_csrf.token}">
                                        <button class="btn btn-outline-danger" type="submit">
                                            Remove
                                        </button>
                                    </form>
                                    <form method="post"
                                          action="/provider/services/${service.id}/status">
                                        <input type="hidden" name="${_csrf.parameterName}"
                                               value="${_csrf.token}">
                                        <#if service.status == "ACTIVE">
                                            <button class="btn btn-outline-warning" type="submit">
                                                Deactivate Service
                                            </button>
                                        <#else>
                                            <button class="btn btn-outline-success" type="submit">
                                                Activate Service
                                            </button>
                                        </#if>
                                    </form>
                                </div>
                            </div>
                        </article>
                    </div>
                </#list>
            </div>
        </#if>
    </section>
</main>

<div class="modal fade" id="editProfileModal" tabindex="-1"
     aria-labelledby="editProfileModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title fs-5" id="editProfileModalLabel">Edit Provider Profile</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal"
                        aria-label="Close"></button>
            </div>
            <form method="post" action="/provider/profile">
                <div class="modal-body">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="providerName" class="form-label">Provider Name</label>
                            <input type="text" class="form-control" id="providerName"
                                   name="name" value="${provider.name}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="providerLocation" class="form-label">Location</label>
                            <input type="text" class="form-control" id="providerLocation"
                                   name="serviceArea" value="${provider.serviceArea}" required>
                        </div>
                        <div class="col-12">
                            <label for="providerDescription" class="form-label">Description</label>
                            <textarea class="form-control" id="providerDescription"
                                      name="experience" rows="4">${provider.experience!}</textarea>
                        </div>
                        <div class="col-md-6">
                            <label for="providerEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="providerEmail"
                                   name="email" value="${provider.email}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="providerPhone" class="form-label">Phone</label>
                            <input type="tel" class="form-control" id="providerPhone"
                                   name="phoneNumber" value="${provider.phoneNumber}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="providerServiceType" class="form-label">Service Type</label>
                            <input type="text" class="form-control" id="providerServiceType"
                                   name="serviceType" value="${provider.serviceType}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="providerType" class="form-label">Provider Type</label>
                            <input type="text" class="form-control" id="providerType"
                                   name="providerType" value="${provider.providerType}" required>
                        </div>
                        <div class="col-12">
                            <label for="providerPassword" class="form-label">New Password</label>
                            <input type="password" class="form-control" id="providerPassword"
                                   name="password" autocomplete="new-password"
                                   placeholder="Leave blank to keep your current password">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        Cancel
                    </button>
                    <button type="submit" class="btn event-button">Save Changes</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="newServiceModal" tabindex="-1"
     aria-labelledby="newServiceModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title fs-5" id="newServiceModalLabel">Add New Service</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal"
                        aria-label="Close"></button>
            </div>
            <form method="post" action="/provider/services">
                <div class="modal-body">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                    <input type="hidden" name="providerId" value="${provider.id}">
                    <input type="hidden" name="status" id="newServiceStatus" value="ACTIVE">
                    <div class="row g-3">
                        <div class="col-md-8">
                            <label for="serviceName" class="form-label">Service Name</label>
                            <input type="text" class="form-control" id="serviceName"
                                   name="name" placeholder="e.g. Wedding Photography" required>
                        </div>
                        <div class="col-md-4">
                            <label for="servicePrice" class="form-label">Starting Price</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" class="form-control" id="servicePrice"
                                       name="price" placeholder="500" min="0" step="0.01" required>
                            </div>
                        </div>
                        <div class="col-12">
                            <label for="serviceDescription" class="form-label">
                                Service Description
                            </label>
                            <textarea class="form-control" id="serviceDescription"
                                      name="description" rows="4"
                                      placeholder="Describe what this service includes..."
                                      required></textarea>
                        </div>
                        <div class="col-md-6">
                            <label for="serviceCategory" class="form-label">Category</label>
                            <select class="form-select" id="serviceCategory" name="category" required>
                                <option value="" selected disabled>Select a category</option>
                                <option>Photography</option>
                                <option>Music &amp; Entertainment</option>
                                <option>Decorations</option>
                                <option>Catering</option>
                                <option>Event Planning</option>
                                <option>Other</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="serviceDuration" class="form-label">Duration (minutes)</label>
                            <input type="number" class="form-control" id="serviceDuration"
                                   name="duration" placeholder="e.g. 240" min="1" required>
                        </div>
                        <div class="col-12">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox"
                                       id="serviceAvailable" checked
                                       data-status-target="newServiceStatus">
                                <label class="form-check-label" for="serviceAvailable">
                                    Make this service available immediately
                                </label>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        Cancel
                    </button>
                    <button type="submit" class="btn event-button">Add Service</button>
                </div>
            </form>
        </div>
    </div>
</div>

<#list services as service>
    <div class="modal fade" id="editServiceModal${service.id}" tabindex="-1"
         aria-labelledby="editServiceModalLabel${service.id}" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title fs-5" id="editServiceModalLabel${service.id}">
                        Edit Service
                    </h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"
                            aria-label="Close"></button>
                </div>
                <form method="post" action="/provider/services/${service.id}">
                    <div class="modal-body">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                        <input type="hidden" name="providerId" value="${provider.id}">
                        <input type="hidden" name="status" id="serviceStatus${service.id}"
                               value="${service.status}">
                        <div class="row g-3">
                            <div class="col-md-8">
                                <label for="serviceName${service.id}" class="form-label">
                                    Service Name
                                </label>
                                <input type="text" class="form-control"
                                       id="serviceName${service.id}" name="name"
                                       value="${service.name}" required>
                            </div>
                            <div class="col-md-4">
                                <label for="servicePrice${service.id}" class="form-label">
                                    Starting Price
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text">$</span>
                                    <input type="number" class="form-control"
                                           id="servicePrice${service.id}" name="price"
                                           value="${service.price}" min="0" step="0.01" required>
                                </div>
                            </div>
                            <div class="col-12">
                                <label for="serviceDescription${service.id}" class="form-label">
                                    Service Description
                                </label>
                                <textarea class="form-control"
                                          id="serviceDescription${service.id}"
                                          name="description" rows="4"
                                          required>${service.description}</textarea>
                            </div>
                            <div class="col-md-6">
                                <label for="serviceCategory${service.id}" class="form-label">
                                    Category
                                </label>
                                <select class="form-select" id="serviceCategory${service.id}"
                                        name="category" required>
                                    <option value="Photography"
                                            <#if service.category == "Photography">selected</#if>>
                                        Photography
                                    </option>
                                    <option value="Music &amp; Entertainment"
                                            <#if service.category == "Music & Entertainment">selected</#if>>
                                        Music &amp; Entertainment
                                    </option>
                                    <option value="Decorations"
                                            <#if service.category == "Decorations">selected</#if>>
                                        Decorations
                                    </option>
                                    <option value="Catering"
                                            <#if service.category == "Catering">selected</#if>>
                                        Catering
                                    </option>
                                    <option value="Event Planning"
                                            <#if service.category == "Event Planning">selected</#if>>
                                        Event Planning
                                    </option>
                                    <option value="Other"
                                            <#if service.category == "Other">selected</#if>>
                                        Other
                                    </option>
                                    <#if service.category != "Photography"
                                            && service.category != "Music & Entertainment"
                                            && service.category != "Decorations"
                                            && service.category != "Catering"
                                            && service.category != "Event Planning"
                                            && service.category != "Other">
                                        <option value="${service.category}" selected>
                                            ${service.category}
                                        </option>
                                    </#if>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="serviceDuration${service.id}" class="form-label">
                                    Duration (minutes)
                                </label>
                                <input type="number" class="form-control"
                                       id="serviceDuration${service.id}" name="duration"
                                       value="${service.duration}" min="1" required>
                            </div>
                            <div class="col-12">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox"
                                           id="serviceAvailable${service.id}"
                                           data-status-target="serviceStatus${service.id}"
                                           <#if service.status == "ACTIVE">checked</#if>>
                                    <label class="form-check-label"
                                           for="serviceAvailable${service.id}">
                                        Make this service available immediately
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            Cancel
                        </button>
                        <button type="submit" class="btn event-button">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</#list>

<#include "/shared/footer.ftlh">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.querySelectorAll("[data-status-target]").forEach(function (availabilityCheckbox) {
        const statusInput = document.getElementById(availabilityCheckbox.dataset.statusTarget);
        const updateStatus = function () {
            statusInput.value = availabilityCheckbox.checked ? "ACTIVE" : "INACTIVE";
        };
        availabilityCheckbox.addEventListener("change", updateStatus);
    });
</script>
</body>
</html>
