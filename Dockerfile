# syntax=docker/dockerfile:1
FROM node:24-alpine
WORKDIR /app

# Copy only dependency files first
COPY package.json package-lock.json ./

# Install only prod dependencies
RUN npm install --omit=dev

# Copy the rest of the application
COPY . .

# Start the app
CMD ["node", "src/index.js"]

EXPOSE 3000
