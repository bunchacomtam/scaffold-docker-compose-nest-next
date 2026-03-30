# Use Node.js 20 as the base image
FROM node:20.19.4-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    locales \
    nano \
    git \
    curl \
    net-tools

# Install pnpm globally
RUN npm install -g pnpm

# Expose the port your app is running on (adjust as needed)

# next (default react)
EXPOSE 3000

# nest (microservice)
EXPOSE 8000 8001 8002 8003 8004 8005 8006 8007 8008 8009 8010 8011 8012 8013

# vite
EXPOSE 5173

# socket server
EXPOSE 6001

# make idling for default running command (the npm start command will declare on docker-compose.yml entrypoint)
CMD ["tail","-f","/dev/null"]
