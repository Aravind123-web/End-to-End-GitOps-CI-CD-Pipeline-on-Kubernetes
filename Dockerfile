# Stage 1: Install application dependencies
FROM node:24-alpine AS builder

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install --omit=dev

COPY index.js ./

# Stage 2: Minimal Node.js runtime
FROM gcr.io/distroless/nodejs24-debian13:nonroot

WORKDIR /usr/src/app

COPY --from=builder /usr/src/app/node_modules ./node_modules
COPY --from=builder /usr/src/app/index.js ./index.js
COPY --from=builder /usr/src/app/package.json ./package.json

EXPOSE 3000

CMD ["index.js"]