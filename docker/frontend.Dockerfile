
# ==================================
# STAGE 1: Build React application
# ==================================

FROM node:20-alpine AS build

WORKDIR /app

# Copy package configuration
COPY frontend/package*.json ./

# Install dependencies
RUN npm install

# Copy React source code
COPY frontend/ .

# Create production build
RUN npm run build


# ==================================
# STAGE 2: Serve using Nginx
# ==================================

FROM nginx:alpine

# Remove default Nginx configuration
RUN rm /etc/nginx/conf.d/default.conf

# Copy our custom Nginx configuration
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf

# Copy React production build from stage 1
COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
