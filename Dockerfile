# Build the React client
FROM node:20-alpine AS client-build
WORKDIR /app/client
COPY client/package.json client/package-lock.json ./
COPY client/ .
RUN npm ci
RUN npm run build

# Build the Express server and package the final app
FROM node:20-alpine AS server-build
WORKDIR /app
COPY server/package.json ./server/
RUN cd server && npm install --production
COPY server ./server
COPY --from=client-build /app/client/dist ./client/dist

ENV NODE_ENV=production
ENV PORT=8001

WORKDIR /app/server
EXPOSE 8001
CMD ["node", "server.js"]
