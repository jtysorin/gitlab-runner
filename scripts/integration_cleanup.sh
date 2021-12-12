#!/bin/bash

INTEGRATION_RUNNER_NAME=${INTEGRATION_RUNNER_NAME:-integration-runner}

kubectl delete pod nslookup
helm uninstall "$INTEGRATION_RUNNER_NAME"

kubectl wait --for=delete pod -l "release=$INTEGRATION_RUNNER_NAME"