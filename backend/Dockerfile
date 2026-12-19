FROM node:22-alpine

WORKDIR /app

RUN chown node:node /app

ENV NODE_ENV=production

USER node

COPY package*.json ./

RUN npm ci --omit=dev

COPY --chown=node:node . .

EXPOSE 4000

CMD ["npm", "start"]