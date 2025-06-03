FROM node:22-bullseye

WORKDIR /app

COPY package.json /. 

RUN npm install

COPY . . 

CMD [ "npm" , "start" ]

# No need of this dockerfile