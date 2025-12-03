FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY . .

# Build the application
RUN npm run build

# Create directory for SQLite database
RUN mkdir -p /sql-directory

# Expose port
EXPOSE 3000

# Start the application
CMD ["npm", "start"]
