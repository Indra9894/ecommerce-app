# Use an nginx base image
FROM nginx:alpine

# Copy custom website files to nginx directory
COPY . /usr/share/nginx/html

EXPOSE 80
