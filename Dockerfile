# Use nginx as the base image to serve static HTML files
FROM nginx:alpine

# Copy HTML files to nginx html directory
COPY *.html /usr/share/nginx/html/

# Expose port 80 for web traffic
EXPOSE 80

# Nginx starts automatically, so no CMD needed
# The base image already has CMD ["nginx", "-g", "daemon off;"]

