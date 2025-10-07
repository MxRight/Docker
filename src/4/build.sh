#!/bin/bash

docker build -t mydocker:1.0 .
docker run -d -p 80:81 --name myserver -v "$(pwd)/nginx/nginx.conf:/etc/nginx/nginx.conf" mydocker:1.0

docker ps

curl http://localhost:80
curl http://localhost:80/status