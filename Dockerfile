# Use official nginx base image
FROM nginx:alpine

# Remove default nginx static files
RUN rm -rf /usr/share/nginx/html/*

# Copy your index.html into nginx public folder
COPY index.html /usr/share/nginx/html/

# Expose port (Nginx listens on 80 by default)
EXPOSE 80

# Run nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
