FROM nginx
WORKDIR /home
COPY ./nginx/nginx.conf /etc/nginx/nginx.conf
COPY ./server/server.c .
COPY ./start.sh .

RUN apt-get update && apt-get install -y gcc spawn-fcgi libfcgi-dev && gcc -o server server.c -lfcgi
ENTRYPOINT ["/bin/sh", "start.sh"]