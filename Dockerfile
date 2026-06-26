FROM node:20-alpine3.19 as base

FROM base as builder

WORKDIR /home/build

COPY package*.json ./

COPY tsconfig.json .

RUN npm ci

COPY src/ src/

# Build the TypeScript code
RUN npm run build

FROM base as runner

WORKDIR /home/app
ENV PORT=5000

COPY --from=builder /home/build/dist/ dist/
COPY --from=builder /home/build/package*.json ./

# Install only production dependencies
RUN npm ci --omit=dev

EXPOSE 5000

CMD ["node", "dist/server.js"]
