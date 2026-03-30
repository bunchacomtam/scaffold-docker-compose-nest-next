FROM nginx:latest

# Install Netcat (nc), to checking another service, like php => `nc -zv php-bocm-sk 9000`
RUN apt-get update && apt-get install -y netcat-traditional
