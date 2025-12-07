# R Shiny Docker Integration

This project demonstrates how to containerize an R Shiny application using Docker, making it portable and easy to deploy across different environments.

## Overview

This project packages an R Shiny application into a Docker container, allowing you to run your Shiny app consistently regardless of the host system. The Docker container includes all necessary R dependencies and system libraries, ensuring your app runs the same way everywhere.

## How Docker Integration Works

### Base Image
The Dockerfile uses `rocker/shiny` as the base image, which is a pre-configured Docker image containing:
- R runtime environment
- Shiny server and required packages
- System dependencies needed for R and Shiny

### Container Structure

1. **Application Directory**: The container creates `/home/shiny-app` directory to house your Shiny application files.

2. **System Dependencies**: Additional system packages (like `vim` in this example) can be installed using `apt-get`. This is useful for debugging or adding system-level tools.

3. **R Package Installation**: R packages required by your Shiny app can be installed using `install.packages()` commands. Uncomment and modify the RUN command in the Dockerfile to add your dependencies.

4. **Application Copying**: Your Shiny app files from the `app_src/` directory are copied into the container at `/home/shiny-app/`.

5. **Port Exposure**: The container exposes port `9870`, which is where the Shiny app will be accessible.

6. **Application Execution**: The container runs your Shiny app using Rscript, making it accessible on port 9870.

## Project Structure

```
.
├── Dockerfile          # Docker configuration file
├── README.md          # This file
├── testScript.sh      # Quick build and run script
└── app_src/           # Your Shiny application source files
    └── app.R          # Main Shiny application file
```

## Building and Running

### Build the Docker Image

```bash
docker build --platform=linux/amd64 -t example_app .
```

The `--platform=linux/amd64` flag ensures compatibility across different architectures.

### Run the Container

**Basic run:**
```bash
docker run -p 9870:9870 example_app
```

**Run in detached mode (background) with auto-restart:**
```bash
docker run -p 443:9870 -d --restart unless-stopped example_app
```

**Run interactively (for testing):**
```bash
docker run -p 9870:9870 -it example_app
```

### Quick Test Script

Use the provided `testScript.sh` for quick building and testing:
```bash
chmod +x testScript.sh
./testScript.sh
```

## Customization

### Adding R Dependencies

Edit the Dockerfile and uncomment/modify the R package installation line:

```dockerfile
RUN R -e "install.packages(c('package_1', 'package_2', 'package_3'))"
```

### Adding System Dependencies

Add system packages to the `apt-get install` section:

```dockerfile
RUN apt-get update && apt-get install -y \
    vim \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*
```

### Modifying Your Shiny App

1. Edit files in the `app_src/` directory
2. Rebuild the Docker image
3. Run the new container

## Port Mapping

- **Container Port**: `9870` (internal port where Shiny runs)
- **Host Port**: Can be mapped to any port (e.g., `443`, `3838`, `9870`)
- **Format**: `-p HOST_PORT:CONTAINER_PORT`

Example: `-p 443:9870` maps host port 443 to container port 9870.

## Accessing Your App

Once the container is running, access your Shiny app at:
- `http://localhost:9870` (if using default port mapping)
- `http://localhost:443` (if mapped to port 443)

## Author
- GitHub: [@syther05](https://github.com/syther05)
