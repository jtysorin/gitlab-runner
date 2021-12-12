#!/bin/bash

INTEGRATION_RUNNER_NAME=${INTEGRATION_RUNNER_NAME:-integration-runner}
HELM_POD_RELEASE_LABEL=${HELM_POD_RELEASE_LABEL:-release=$INTEGRATION_RUNNER_NAME}

helm install -f values.yaml --set gitlabUrl="$CI_SERVER_URL",runnerRegistrationToken="$REGISTRATION_TOKEN" "$INTEGRATION_RUNNER_NAME" .
n=0; until ((n >= 320)); do echo "$(kubectl get pods)"|grep "$INTEGRATION_RUNNER_NAME"|grep Running|grep 1/1 && break; n=$((n + 1)); sleep 1; done; ((n < 320))

kubectl describe pod -l "$HELM_POD_RELEASE_LABEL"

kubectl logs -l "$HELM_POD_RELEASE_LABEL" | grep "Runner registered successfully"
