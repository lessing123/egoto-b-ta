param()
if (-not $env:PROJECT_ID -or -not $env:REGION -or -not $env:SERVICE_NAME) {
    Write-Error "Please set PROJECT_ID, REGION and SERVICE_NAME environment variables." -ErrorAction Stop
}

$image = "gcr.io/$($env:PROJECT_ID)/$($env:SERVICE_NAME):latest"

Write-Host "Building container and pushing to $image"
gcloud builds submit --tag $image

Write-Host "Deploying to Cloud Run: $($env:SERVICE_NAME) in $($env:REGION)"
gcloud run deploy $env:SERVICE_NAME --image $image --region $env:REGION --platform managed --allow-unauthenticated

Write-Host "Deployment complete."
