# Use Node 20
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all source files
COPY . .

# Build NestJS
RUN npm run build

# Expose port
EXPOSE 3000

# Start the built app
CMD ["node", "dist/main.js"]
