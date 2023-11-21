# Developement

## Running tests

1. install helm unittest plugin:
    ```bash
    helm plugin install https://github.com/helm-unittest/helm-unittest.git
    ```
2. run tests:
    ```bash
    helm unittest .
    ```

Note: pipeline integration tests require credentials to create resources. So a GitLab team member must start the pipeline who has sufficient permission. If you are a contributor and the integration tests fail for missing credentials, just ask your reviewer to kick off a new pipeline.