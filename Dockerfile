# Use the official Node.js 24 image based on Alpine Linux (lightweight)
FROM node:24-alpine

# Set the working directory inside the container
WORKDIR /usr/src/app

# Copy package.json and package-lock.json to install dependencies
COPY package*.json ./

# Install Node.js dependencies
RUN apk upgrade --no-cache \
    && npm install --omit=dev \
    && npm cache clean --force
# Copy the rest of the application code
COPY index.js ./

# Expose port 3000 so the app can be accessed
EXPOSE 3000

# Command to run the app
CMD ["npm", "start"]