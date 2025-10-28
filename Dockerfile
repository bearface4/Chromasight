# ---- Build Stage ----
FROM cirrusci/flutter:stable AS build

WORKDIR /app
COPY . .

# Build Flutter web release
RUN flutter build web

# ---- Serve Stage ----
FROM nginx:alpine

# Copy the build output to NGINX web root
COPY --from=build /app/build/web /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
