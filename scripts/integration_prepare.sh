#!/bin/bash

kubectl version
kubectl cluster-info

n=0; until ((n >= 60)); do kubectl get nodes|grep Ready && break; n=$((n + 1)); sleep 1; done; ((n < 60))

# Sometimes the node doesn't start at all. This will show us why
kubectl get nodes -o name| xargs kubectl describe

n=0; until ((n >= 60)); do kubectl get serviceaccount default -o name && break; n=$((n + 1)); sleep 1; done; ((n < 60))

kubectl apply -f scripts/nslookup_pod.yaml

n=0; until ((n >= 60)); do kubectl get pods|grep nslookup|grep Completed && break; n=$((n + 1)); sleep 1; done; ((n < 60))
kubectl logs nslookup

curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash