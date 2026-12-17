FROM quay.io/lyfe00011/md:beta
WORKDIR /app
COPY . .
RUN yarn install
CMD ["npm", "start"]