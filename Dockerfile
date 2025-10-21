# Step 1: Use an official Go image as the build environment
FROM golang:1.25 AS builder

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy go.mod and go.sum first (if you have them)
COPY go.mod ./

# Step 4: Download dependencies
RUN go mod download

# Step 5: Copy the rest of the app
COPY . .

# Step 6: Build the Go binary
RUN go build -o main .

# Step 7: Use a smaller final image
FROM debian:bookworm-slim

# Step 8: Set working directory
WORKDIR /root/

# Step 9: Copy the binary from the builder stage
COPY --from=builder /app/main .

# Step 🔟: Expose port 8080
EXPOSE 8080

# Step 11: Run the binary
CMD ["./main"]
