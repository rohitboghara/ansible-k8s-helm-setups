#!/bin/sh



echo "Install KIND "
echo "installing start"

[ $(uname -m) = x86_64 ] && curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.30.0/kind-linux-amd64

chmod +x ./kind

mv ./kind /usr/local/bin/kind

echo "Downlaod Complate"
