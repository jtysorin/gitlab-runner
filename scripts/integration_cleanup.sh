#!/bin/bash

INTEGRATION_RUNNER_NAME=${INTEGRATION_RUNNER_NAME:-integration-runner}

kubectl delete pod nslookup
helm uninstall "$INTEGRATION_RUNNER_NAME"

n=0; until ((n >= 60)); do if [[ $(kubectl get pods) == "" ]]; then break; fi; n=$((n + 1)); sleep 1; done; ((n < 60))