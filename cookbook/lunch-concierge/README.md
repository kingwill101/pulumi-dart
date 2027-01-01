# Lunch Concierge

Lunch Concierge is the complete full stack Dart demo from the Terradart
cookbook, with its infrastructure ported to Pulumi Dart. It includes a Flutter
Web client, a Dart server using Shelf and Genkit, shared schemantic request and
response types, private Cloud SQL persistence, Cloud Run, Agent Platform, and
IAP on GCP. The AWS branch keeps the same client/server/shared application and
uses RDS, ECR, ECS/Fargate, and an Application Load Balancer.

The client, server, shared package, tests, Dockerfile, and architecture diagram
are copied from the upstream recipe. The Pulumi program is at the package root
and provisions the same Google Cloud topology.

![Lunch Concierge architecture](docs/architecture.png)

## Project layout

```text
cookbook/lunch-concierge/
├── client/       Flutter Web UI
├── server/       Shelf routes, Genkit flow, PostgreSQL, and IAP middleware
├── shared/       schemantic wire types
├── docs/         architecture diagram
├── lib/          Pulumi infrastructure stack
└── Pulumi.yaml
```

The client and server use the same `LunchRequest`, `LunchResponse`, and
`LunchSuggestion` schemas from `shared/lib/schema.dart`. Pulumi passes the
project, region, database name, and database user to the Cloud Run app through
runtime environment variables.

## Install dependencies

Run these commands from this directory:

```bash
dart pub get
dart pub get --directory shared
dart pub get --directory server
flutter pub get --directory client
```

The application packages are standalone packages. Their upstream workspace
markers were removed because this Pulumi repository has a different root
workspace layout.

## Provision Google Cloud

The stack builds and pushes the application image through Pulumi, so no
separate Artifact Registry bootstrap or Docker login is required. Configure the
Pulumi stack first:

```bash
pulumi stack init dev
pulumi config set gcp:project YOUR_PROJECT_ID
pulumi config set gcp:region asia-northeast1
pulumi config set invokerEmail you@example.com
pulumi config set projectNumber YOUR_PROJECT_NUMBER
```

`projectNumber` is optional, but setting it allows Pulumi to grant the IAP
service agent `roles/run.invoker` on the Cloud Run service. Configure Google
credentials using your normal Pulumi GCP provider setup.

Run the complete deployment:

```bash
pulumi up
```

The stack creates the enabled APIs, Artifact Registry repository, VPC and
private service networking, runtime service account and IAM grants, private
Cloud SQL for PostgreSQL with IAM authentication, Cloud Run with the app and
Cloud SQL Proxy sidecar, direct VPC egress, and native Pulumi IAP access
resources.

## Provision AWS

The AWS path does not require GCP billing. Pulumi creates the ECR repository,
builds and pushes the image through the Pulumi Docker Build provider, and
deploys ECS/Fargate behind an Application Load Balancer in one update:

```bash
pulumi stack init aws-dev
pulumi config set provider aws
pulumi config set aws:region us-east-1
pulumi config set region us-east-1
pulumi config set --secret dbPassword 'choose-a-password'
pulumi up
```

The default model is `amazon.nova-micro-v1:0`. Override it with
`pulumi config set bedrockModelId MODEL_ID` when experimenting with another
Bedrock model.

If the AWS account has not been enabled for Bedrock, run the complete demo with
deterministic recommendations while keeping the same ECS, database, and image
path:

```bash
pulumi config set aiProvider stub
pulumi up
```

Switch back to Bedrock after account access is available with
`pulumi config set aiProvider bedrock`.

Set `imageUri` only when deploying an image built by another pipeline. When it
is absent, the `ContainerImage` component builds from this demo directory and
passes the pushed digest to the runtime service.

The AWS server uses Amazon Bedrock with `amazon.nova-micro-v1:0` by default, a
low-cost text model suited to this small structured response. Pulumi creates a
separate ECS task role with permission to invoke Bedrock. The provider-specific
resource classes are in [`../components/`](../components/).

IAP also needs an OAuth client. Projects in an organization can use a
Google-managed client; a standalone project needs a custom OAuth client
configured in Google Cloud Console. The Pulumi stack manages the Cloud Run IAP
resource and access bindings, but it cannot create the OAuth consent screen or
client credentials. The optional `IAP_AUDIENCE` environment variable enables
the server’s application-level JWT check in addition to the IAP edge check.

## Application configuration

Pulumi injects the infrastructure-owned values into the application container
as `LUNCH_PROJECT_ID`, `LUNCH_REGION`, `LUNCH_DATABASE_NAME`, and
`LUNCH_DATABASE_USER`. The server reads these values at startup, so the image
can be built once and promoted between stacks without rewriting application
source.

## Run locally

Build the Flutter client, then serve its output with the Dart server:

```bash
export LUNCH_PROJECT_ID="$(pulumi stack output project_id)"
export LUNCH_REGION="$(pulumi stack output region)"
export LUNCH_DATABASE_NAME="$(pulumi stack output database_name)"
export LUNCH_DATABASE_USER="$(pulumi stack output database_user)"
cd client
flutter build web --release
cd ../server
PUBLIC_DIR=../client/build/web dart run bin/server.dart
```

The server listens on port 8080. Set `IAP_AUDIENCE` to enable application-level
IAP JWT verification; leave it unset for local development. The GCP deployment
uses Application Default Credentials for Genkit Vertex AI. The AWS deployment
sets `LUNCH_AI_PROVIDER=bedrock` and uses the ECS task role for Bedrock
credentials. Both deployments connect to PostgreSQL through the runtime values
injected by Pulumi.

## Container image

[`server/Dockerfile`](server/Dockerfile) builds the Flutter Web client, compiles
the Dart server, and packages both into a small runtime image. Run the Docker
build from this demo directory so the `COPY` paths resolve:

```bash
docker build -f server/Dockerfile -t IMAGE_URI .
```

The resulting container serves the Flutter assets and `/api/lunch` from the
same Cloud Run service.

## Tests

```bash
dart analyze
dart analyze --directory shared
dart analyze --directory server
dart test --directory server
flutter analyze --directory client
flutter test --directory client
```

The server stores each successful suggestion in the `lunch_suggestions` table.
The runtime service account needs schema and table privileges in the `lunch`
database. The server creates the table when it can; grant database privileges
to `lunch-sql-client@YOUR_PROJECT_ID.iam` if the first request cannot persist
history.

The upstream application reference is available in
`third_party/terradart/cookbook/lunch-concierge/`.
