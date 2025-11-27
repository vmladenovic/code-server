# Use an official Ubuntu base image
FROM ubuntu:22.04

# Set the working directory inside the container
WORKDIR /app

# Install dependencies and tools
# Includes curl (for the install script), git, Node.js, and Python 3
RUN apt-get update && apt-get install -y \
    curl \
    git \
    nodejs \
    npm \
    python3 \
    python3-pip \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install code-server using the official install script
RUN curl -fsSL https://code-server.dev/install.sh | sh

# (Optional) Install some common VS Code extensions
# You can find extension IDs in the VS Code Marketplace
RUN code-server --install-extension ms-python.python \
    --install-extension dbaeumer.vscode-eslint \
    --install-extension esbenp.prettier-vscode

# Expose the port where code-server runs (default 8080)
EXPOSE 8080

# Set the default command to run when the container starts
# --bind-addr 0.0.0.0:8080 makes it accessible from outside the container
# --auth none disables password protection for simplicity in a local/trusted environment
# For a secure environment, use a password (see Option 1 in the previous response)
CMD ["code-server", "--bind-addr", "0.0.0.0:8080", "--auth", "none"]
