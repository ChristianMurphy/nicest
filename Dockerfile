FROM node:26@sha256:e1ad779fb36926d6b5307814faec1b3221af7e761c7c665b028be0107b6964ae

RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app
COPY package.json /usr/src/app/
RUN npm install
COPY . /usr/src/app
RUN npm link .
EXPOSE 8080
CMD nicest dev
