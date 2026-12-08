<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Dashboard - Event Crew</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<nav class="navbar navbar-expand-lg bg-ec-light-blue">
    <div class="container-fluid">
        <a class="navbar-brand link-light fw-bold" href="/provider/dashboard">Event Crew</a>
        <a class="nav-link nav-button" href="/provider/dashboard">Dashboard</a>
    </div>
</nav>

<main class="container py-4">
    <header class="text-center dashboard-header my-4">
        <h1>Welcome, ${provider.name}</h1>
        <p class="lead">Manage your provider profile and event services.</p>
    </header>

    <#if successMessage??>
        <div class="alert alert-success" role="status">${successMessage}</div>
    </#if>
    <#if errorMessage??>
        <div class="alert alert-danger" role="alert">${errorMessage}</div>
    </#if>

    <section class="card provider-preview-card mb-4">
        <div class="card-body p-4">
            <h2 class="provider-name">${provider.name}</h2>
            <p class="text-muted mb-2">
                <i class="bi bi-geo-alt-fill"></i> ${provider.serviceArea}
                <span class="ms-3">${provider.serviceType}</span>
            </p>
            <p class="mb-1">${provider.email} · ${provider.phoneNumber}</p>
            <p class="mb-3">${provider.experience!}</p>
            <hr>
            <h3 class="provider-section-title h4">Services Offered</h3>
            <#if services?size == 0>
                <p class="text-muted">You have not added any services yet.</p>
            <#else>
                <div class="row g-3">
                    <#list services as service>
                        <div class="col-lg-6">
                            <article class="provider-service d-block">
                                <div class="d-flex justify-content-between align-items-start gap-3">
                                    <div>
                                        <h4 class="h5">${service.name}</h4>
                                        <p>${service.description}</p>
                                    </div>
                                    <span class="badge text-bg-light">${service.status}</span>
                                </div>
                                <p class="small text-muted mb-2">
                                    ${service.category} · $${service.price} · ${service.duration} minutes
                                </p>
                                <details>
                                    <summary class="text-primary">Edit service</summary>
                                    <form class="mt-3" method="post"
                                          action="/provider/services/${service.id}">
                                        <input type="hidden" name="providerId" value="${provider.id}">
                                        <div class="mb-2">
                                            <label class="form-label" for="edit-name-${service.id}">Service name</label>
                                            <input class="form-control" id="edit-name-${service.id}"
                                                   name="name" value="${service.name}" required>
                                        </div>
                                        <div class="mb-2">
                                            <label class="form-label" for="edit-description-${service.id}">Description</label>
                                            <textarea class="form-control" id="edit-description-${service.id}"
                                                      name="description" rows="3" required>${service.description}</textarea>
                                        </div>
                                        <div class="row g-2">
                                            <div class="col-md-4">
                                                <label class="form-label" for="edit-price-${service.id}">Price</label>
                                                <input class="form-control" id="edit-price-${service.id}"
                                                       name="price" type="number" min="0" step="0.01"
                                                       value="${service.price}" required>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label" for="edit-category-${service.id}">Category</label>
                                                <input class="form-control" id="edit-category-${service.id}"
                                                       name="category" value="${service.category}" required>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label" for="edit-duration-${service.id}">Duration (minutes)</label>
                                                <input class="form-control" id="edit-duration-${service.id}"
                                                       name="duration" type="number" min="1"
                                                       value="${service.duration}" required>
                                            </div>
                                        </div>
                                        <div class="my-2">
                                            <label class="form-label" for="edit-status-${service.id}">Status</label>
                                            <select class="form-select" id="edit-status-${service.id}" name="status" required>
                                                <#if service.status != "ACTIVE" && service.status != "INACTIVE">
                                                    <option value="${service.status}" selected>${service.status}</option>
                                                </#if>
                                                <option value="ACTIVE"<#if service.status == "ACTIVE"> selected</#if>>Active</option>
                                                <option value="INACTIVE"<#if service.status == "INACTIVE"> selected</#if>>Inactive</option>
                                            </select>
                                        </div>
                                        <button class="btn event-button" type="submit">Save Service</button>
                                    </form>
                                    <form class="mt-2" method="post"
                                          action="/provider/services/${service.id}/delete"
                                          onsubmit="return confirm('Remove this service listing?');">
                                        <button class="btn btn-outline-danger" type="submit">Remove Service</button>
                                    </form>
                                </details>
                            </article>
                        </div>
                    </#list>
                </div>
            </#if>
        </div>
    </section>

    <div class="row g-4">
        <section class="col-lg-6">
            <div class="card h-100">
                <div class="card-body p-4">
                    <h2 class="provider-section-title h4">Edit Provider Profile</h2>
                    <form method="post" action="/provider/profile">
                        <div class="mb-3">
                            <label class="form-label" for="profile-name">Name</label>
                            <input class="form-control" id="profile-name" name="name"
                                   value="${provider.name}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-email">Email</label>
                            <input class="form-control" id="profile-email" name="email" type="email"
                                   value="${provider.email}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-phone">Phone number</label>
                            <input class="form-control" id="profile-phone" name="phoneNumber"
                                   value="${provider.phoneNumber}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-area">Service area</label>
                            <input class="form-control" id="profile-area" name="serviceArea"
                                   value="${provider.serviceArea}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-service-type">Service type</label>
                            <input class="form-control" id="profile-service-type" name="serviceType"
                                   value="${provider.serviceType}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-provider-type">Provider type</label>
                            <input class="form-control" id="profile-provider-type" name="providerType"
                                   value="${provider.providerType}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-experience">Experience</label>
                            <textarea class="form-control" id="profile-experience" name="experience"
                                      rows="3" required>${provider.experience!}</textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="profile-password">New password</label>
                            <input class="form-control" id="profile-password" name="password"
                                   type="password" autocomplete="new-password"
                                   placeholder="Leave blank to keep your current password">
                        </div>
                        <button class="btn event-button" type="submit">Save Profile</button>
                    </form>
                </div>
            </div>
        </section>

        <section class="col-lg-6">
            <div class="card h-100">
                <div class="card-body p-4">
                    <h2 class="provider-section-title h4">Create New Service</h2>
                    <form method="post" action="/provider/services">
                        <input type="hidden" name="providerId" value="${provider.id}">
                        <div class="mb-3">
                            <label class="form-label" for="service-name">Service name</label>
                            <input class="form-control" id="service-name" name="name" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="service-description">Description</label>
                            <textarea class="form-control" id="service-description" name="description"
                                      rows="3" required></textarea>
                        </div>
                        <div class="row g-2">
                            <div class="col-md-4">
                                <label class="form-label" for="service-price">Price</label>
                                <input class="form-control" id="service-price" name="price"
                                       type="number" min="0" step="0.01" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label" for="service-category">Category</label>
                                <input class="form-control" id="service-category" name="category" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label" for="service-duration">Duration (minutes)</label>
                                <input class="form-control" id="service-duration" name="duration"
                                       type="number" min="1" required>
                            </div>
                        </div>
                        <div class="my-3">
                            <label class="form-label" for="service-status">Status</label>
                            <select class="form-select" id="service-status" name="status" required>
                                <option value="ACTIVE">Active</option>
                                <option value="INACTIVE">Inactive</option>
                            </select>
                        </div>
                        <button class="btn event-button" type="submit">Add Service</button>
                    </form>
                </div>
            </div>
        </section>
    </div>
</main>
</body>
</html>
