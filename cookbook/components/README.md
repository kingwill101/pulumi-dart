# Cookbook components

This package contains the composable resource classes used by the multi-cloud
cookbook recipes. Each component owns a small provider resource graph and
exposes stable Pulumi outputs for the next component or the application.

The contracts are intentionally small:

- `ObjectStore` exposes a name and URI.
- `DocumentStore` accepts the shared `SeedDocument` contract.
- `ContainerRepository` exposes a repository URL.
- `ContainerImage` builds and pushes an image and exposes its immutable digest.
- `RelationalDatabase` exposes database name, user, host, and port.
- `MessageBus` exposes a topic and subscription endpoint.

Provider adapters keep native settings inside the component. For example,
`GcpPostgresDatabase` creates Cloud SQL while `AwsPostgresDatabase` creates
RDS, but both satisfy `RelationalDatabase`. Recipe stacks select an adapter
from the top-level `provider` setting and compose it with the other adapters.

The components are Pulumi `ComponentResource` instances, so their child
resources remain visible in the Pulumi resource graph and can be reused by
other cookbook examples. `AwsEcsService` runs an ECR image on Fargate behind an
Application Load Balancer, while `AwsAppRunnerService` remains available for
accounts with App Runner enabled. `ContainerImage` builds and pushes the
application image in the same update and passes its digest to either service.
