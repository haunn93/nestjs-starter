FROM node:18.18.2 as production

ENV NODE_ENV=production

RUN npm install -g @nestjs/cli

WORKDIR /usr/src/app

COPY . .

RUN ls -a

RUN yarn install --frozen-lockfile
RUN yarn run build

CMD ["node", "dist/main"]

# Tell Docker about the port we'll run on.
EXPOSE 4400
