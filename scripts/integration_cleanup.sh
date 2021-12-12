#!/bin/bash

INTEGRATION_RUNNER_NAME=${INTEGRATION_RUNNER_NAME:-integration-runner}
HELM_POD_RELEASE_LABEL=${HELM_POD_RELEASE_LABEL:-release=$INTEGRATION_RUNNER_NAME}

kubectl delete pod nslookup
helm uninstall "$INTEGRATION_RUNNER_NAME"

kubectl wait --for=delete --timeout 120s pod -l "$HELM_POD_RELEASE_LABEL"