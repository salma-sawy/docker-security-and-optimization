#!/usr/bin/env bash

#Usage: ./builder.sh <github-repo> <docker-image>

if [[ "$#" -ne 2 ]]; then
    echo "Usage: ./builder.sh <github-repo> <docker-image>"
    exit 1
fi

link="https://github.com"

github_repo="$link/$1"

docker_repo="$2"

git clone "$github_repo"

folder_name=$(basename "$github_repo" .git)

cd "$folder_name" || exit 1

docker build -t "$docker_repo" .

docker login

docker push "$docker_repo"


