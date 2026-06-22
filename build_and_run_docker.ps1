param(
	[string]$ImageName = "julia-abstract-types-demo",
	[string]$ContainerName = "julia-abstract-types-run"
)

Write-Host "Building Docker image '$ImageName'..."
docker build -t $ImageName .

if ($LASTEXITCODE -ne 0) {
	Write-Error "Docker build failed. Ensure Docker Desktop is running and you have permissions."
	exit $LASTEXITCODE
}

Write-Host "Running container to execute Julia demo..."
docker run --rm --name $ContainerName $ImageName

if ($LASTEXITCODE -ne 0) {
	Write-Error "Docker run failed."
	exit $LASTEXITCODE
}

Write-Host "Demo finished."
