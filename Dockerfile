# ---- Build Stage ----
FROM ghcr.io/cirruslabs/flutter:3.19.0 AS build

WORKDIR /app

# Copy the project files
COPY . .

# Get dependencies and build the Flutter web app
RUN flutter pub get
RUN flutter build web --release

# ---- Serve Stage ----
FROM nginx:alpine

# Copy build output to NGINX's web directory
COPY --from=build /app/build/web /usr/share/nginx/html

# Expose port 80 for web traffic
EXPOSE 80

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]
