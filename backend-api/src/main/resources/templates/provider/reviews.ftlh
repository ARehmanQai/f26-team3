<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Received Reviews - Event Crew</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body class="d-flex flex-column min-vh-100">
<#include "/shared/nav.ftlh">

<main class="container py-4 flex-grow-1">
    <header class="review-header text-center my-4">
        <h1>Received Reviews</h1>
        <p class="lead">Reviews from customers who have booked your services.</p>
    </header>

    <#if successMessage??>
        <div class="alert alert-success" role="status">${successMessage}</div>
    </#if>
    <#if errorMessage??>
        <div class="alert alert-danger" role="alert">${errorMessage}</div>
    </#if>

    <#if reviews?has_content>
        <div class="row g-4">
            <#list reviews as review>
                <div class="col-12">
                    <article class="card review-container my-0">
                        <div class="card-body p-4">
                            <div class="d-flex flex-column flex-md-row justify-content-between gap-3">
                                <div>
                                    <h2 class="review-title h4 mb-2">${review.customerName}</h2>
                                    <p class="mb-1"><strong>Service provided:</strong> ${review.serviceName}</p>
                                    <p class="mb-1"><strong>Date:</strong> ${review.serviceDateLabel}</p>
                                    <#if review.serviceLocation??>
                                        <p class="mb-2"><strong>Location:</strong> ${review.serviceLocation}</p>
                                    </#if>
                                </div>
                                <div class="provider-rating" aria-label="${review.rating} out of 5 stars">
                                    <#list 1..review.rating as star>
                                        <i class="bi bi-star-fill" aria-hidden="true"></i>
                                    </#list>
                                    <span class="text-muted ms-1">${review.rating}/5</span>
                                </div>
                            </div>

                            <blockquote class="blockquote mt-3 mb-4">
                                <p>${review.comments}</p>
                            </blockquote>

                            <#if review.hasReply()>
                                <div class="alert alert-light border">
                                    <strong>Your response</strong>
                                    <p class="mb-0">${review.replyText}</p>
                                </div>
                            </#if>

                            <form method="post" action="/provider/reviews/${review.id}/reply">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                <label class="form-label" for="reply-${review.id}">
                                    <#if review.hasReply()>Update your reply<#else>Reply to ${review.customerName}</#if>
                                </label>
                                <textarea class="form-control mb-3" id="reply-${review.id}" name="replyText"
                                          rows="3" maxlength="2000" required
                                          placeholder="Write a response to this review"><#if review.hasReply()>${review.replyText}</#if></textarea>
                                <button class="btn event-button" type="submit">
                                    <#if review.hasReply()>Update Reply<#else>Reply</#if>
                                </button>
                            </form>
                        </div>
                    </article>
                </div>
            </#list>
        </div>
    <#else>
        <div class="card review-container my-0">
            <div class="card-body text-center p-4">
                <p class="mb-0">You have not received any reviews yet.</p>
            </div>
        </div>
    </#if>
</main>

<#include "/shared/footer.ftlh">
</body>
</html>
