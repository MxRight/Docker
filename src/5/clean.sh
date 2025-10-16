#!/bin/bash

docker stop myserver
docker rm myserver
docker ps -a
docker rmi mydocker:1.0
docker images