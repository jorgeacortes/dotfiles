FROM ubuntu:22.04

# Install dependencies for testing dotfiles setup
# Note: This Dockerfile tests Linux compatibility.
# macOS-specific features (like /opt/homebrew/bin) won't be tested in Docker.
RUN apt-get update \
      && apt-get install -y git curl grep bash \
      && rm -rf /var/lib/apt/lists/*

RUN useradd -ms /bin/bash user
RUN mkdir -p /home/user/dotfiles

# Create a basic .bashrc if it doesn't exist (needed for bash_profile sourcing)
RUN touch /home/user/.bashrc

WORKDIR /home/user/dotfiles

# Copy test files (tests will be run when container is started with test script)
# To run tests during build, uncomment the following line:
# COPY tests/ ./tests/
# COPY setup.sh bash_config bash_local bash_profile git/ ./
# RUN bash -c "printf 'user\nuser@example.com\n' | bash setup.sh && ./tests/setup_test.sh"