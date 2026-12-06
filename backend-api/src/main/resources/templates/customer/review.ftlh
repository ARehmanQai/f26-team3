<#include "/shared/customer-nav.ftlh">
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Review</title>
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>


<body>


    <div class = "container mt-5 text-center review-header">

        <#if errorMessage??>
        <div class="alert alert-danger alert-dismissible fade show text-center" role="alert">
             ${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    </#if>
        <h1> Leave a Review </h1>
        <p class = "text-center"> Share your experience with this service provider.</p>
    </div>

    <div class="container mt-4">
        <div class="card mx-auto" style="max-width: 650px;">
            <div class="card-body p-4">
                <h2 class= "review-title"> Your review for Placeholder</h2>
                <form class = "review-container" action="/customer/services/${service.id}/review" method="post">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                     <div class="mb-3">
                        <label for="rating" class="form-label">
                            Rating (1-5)
                        </label>
                       <input type="number" class="form-control" id="rating" name="rating" min="1" max="5" required placeholder="Enter a rating from 1 to 5.">
                        </div>

                        <div class="mb-3">
                        <label for="review" class="form-label"> Your Review </label>

                        <textarea class="form-control" id="review" name="comments" rows="5" required placeholder="Share your experience"></textarea>
                            </div>

                    <button type="submit" class="btn signup-button">Submit Review</button>

                    <a href="/customer/bookings" class="btn event-button"> Back to My Bookings</a>

                    </form>
                    </div>
                    </div>
                    </div>
<#include "/shared/footer.ftlh">
</body>
</html>