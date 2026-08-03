FROM nginx:alpine

# Copy static website files to the Nginx HTML directory
COPY . /usr/share/nginx/html

# Expose port 80 for web traffic
EXPOSE 80

# Start Nginx when container runs
CMD ["nginx", "-g", "daemon off;"]
