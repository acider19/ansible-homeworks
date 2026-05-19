#!/bin/bash

docker run -d --name fedora balenalib/aarch64-fedora-python:latest tail -f /dev/null
docker run -d --name ubuntu python:3.11-slim tail -f /dev/null

ansible-playbook playbook/site.yaml -i playbook/inventory/prod.yaml --ask-vault-pass

docker stop fedora ubuntu
docker rm fedora ubuntu

docker stop ubuntu
docker rm ubuntu
