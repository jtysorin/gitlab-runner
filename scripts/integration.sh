#!/bin/bash

INTEGRATION_RUNNER_NAME=${INTEGRATION_RUNNER_NAME:-integration-runner}

helm install -f values.yaml --set gitlabUrl="$CI_SERVER_URL",runnerRegistrationToken="$REGISTRATION_TOKEN" "$INTEGRATION_RUNNER_NAME" .
n=0; until ((n >= 360)); do echo "$(kubectl get pods)"|grep "$INTEGRATION_RUNNER_NAME"|grep Running|grep 1/1 && break; n=$((n + 1)); sleep 1; done; ((n < 360))

pod_name=$(kubectl get pods|grep "$INTEGRATION_RUNNER_NAME"|cut -d ' ' -f1)

kubectl describe pod "$pod_name"

kubectl logs "$pod_name" | grep "Runner registered successfully"
