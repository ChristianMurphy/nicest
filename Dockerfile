FROM node:26@sha256:86c78f34c538c01f3b2ee47fdb39fddf7992152d7abf9a4623884ff886731689

RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app
COPY package.json /usr/src/app/
RUN npm install
COPY . /usr/src/app
RUN npm link .
EXPOSE 8080
CMD nicest dev
