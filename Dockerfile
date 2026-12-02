FROM node:22-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Copy the scripts folder before installing
COPY scripts ./scripts

# Install without running scripts (this fixes the error)
RUN npm install --ignore-scripts

# Copy the rest of the project
COPY . .

EXPOSE 5179

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "5179", "--strictPort"]