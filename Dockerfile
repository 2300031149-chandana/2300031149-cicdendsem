# ----------------------------
# 1️⃣ BUILD STAGE (Vite)
# ----------------------------
FROM node:18-alpine AS build


WORKDIR /app

# Copy only package files first (for caching)
COPY package*.json ./

RUN npm install

# Copy everything
COPY . .

# Build optimized production files
RUN npm run build

# ----------------------------
# 2️⃣ PRODUCTION STAGE (Nginx)
# ----------------------------
FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

