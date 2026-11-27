FROM docker

# This image contains Docker CLI and Git.
# We will use the host's Docker daemon by mounting the Docker socket.

WORKDIR /app

COPY builder.sh .

ENTRYPOINT [ "./builder.sh" ]