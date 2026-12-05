FROM node:26@sha256:f5effcf17a0012bce2f6cd1f2d751f194d950c01d32d6969a292e3989dd0d08d

RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app
COPY package.json /usr/src/app/
RUN npm install
COPY . /usr/src/app
RUN npm link .
EXPOSE 8080
CMD nicest dev
