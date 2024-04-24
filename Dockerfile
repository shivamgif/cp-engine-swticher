# Use the official ubuntu 20.04 image
FROM ubuntu:20.04

ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC

#RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN apt-get update && apt-get install -y npm python3 gcc

RUN npm install @dodona/dolos

# Command to run when the container starts
ENTRYPOINT [ "sh", "-c", "cd /tmp && python3 main.py $1 $2" ]

