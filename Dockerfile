FROM node:22-alpine
WORKDIR /app
COPY server/index.cjs ./server/index.cjs
ENV NODE_ENV=production
EXPOSE 8787
USER node
CMD ["node", "server/index.cjs"]
