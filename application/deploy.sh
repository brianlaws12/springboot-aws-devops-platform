#!/bin/bash

if [ "$1" = "test" ];then
     echo "running tests"
     mvn test
elif [ "$1" = "build" ];then
     echo "building docker image"
     docker build -t awsdevopsproject:local .
elif [ "$1" = "run" ]; then
     echo "starting docker container"
     CONTAINER_NAME="awsdevopsproject-local"
     cleanup() { docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true; }
     trap cleanup EXIT

     docker run -d --rm --name "$CONTAINER_NAME" -p 8080:8080 awsdevopsproject:local

     for _ in $(seq 1 30); do
          if curl -sf http://localhost:8080/health >/dev/null; then
               break
          fi
          sleep 1
     done

     curl -i http://localhost:8080/health; echo
     curl -i http://localhost:8080/; echo
fi


