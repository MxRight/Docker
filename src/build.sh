#!/bin/bash

#export DOCKER_CONTENT_TRUST=1

docker build -t mydocker:1.0 .
#docker build -t renatan/mydocker:1.0 .

#docker login

#docker push docker.io/renatan/mydocker:1.0
#docker tag mydocker:1.0 renatan/mydocker:1.0

#docker trust inspect renatan/mydocker:1.0

#docker run -d -p 80:81 --name myserver -v "$(pwd)/nginx/nginx.conf:/etc/nginx/nginx.conf" renatan/mydocker:1.0
docker run -d -p 80:81 --name myserver -v "$(pwd)/nginx/nginx.conf:/etc/nginx/nginx.conf" mydocker:1.0

docker ps

curl http://localhost:80

curl http://localhost:80/status