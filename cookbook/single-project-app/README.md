# single-project-app

This Pulumi Dart recipe ports Terradart's single-project application pattern.
The GCP branch provisions Cloud Run v2, private Cloud SQL for PostgreSQL,
Secret Manager, Pub/Sub, IAM, VPC Service Networking, and Cloud Monitoring.
The AWS branch uses RDS PostgreSQL, SNS/SQS, and App Runner.

The stack enables the eight APIs used by the recipe, reserves a `/16` private
services range, and makes the Cloud SQL instance depend on the active peering
connection. The database password is supplied through Pulumi secret
configuration and reaches Cloud SQL and Cloud Run through write only or secret
inputs.

The Pulumi program exports the Cloud Run URI, SQL connection name, Pub/Sub
names, uptime check ID, and alert policy name. Pulumi stack outputs replace the
generated application export file used by the Terradart version.

## Run

Set a GCP project, region, password, and notification address in a stack:

```bash
dart pub get
pulumi stack init dev
pulumi config set gcp:project YOUR_PROJECT_ID
pulumi config set gcp:region asia-northeast1
pulumi config set --secret dbPassword 'choose-a-password'
pulumi config set alertEmail you@example.com
pulumi preview
pulumi up
```

The AWS implementation uses a two-step ECR bootstrap and requires a Pulumi
secret for the RDS password:

```bash
pulumi stack init aws-dev
pulumi config set provider aws
pulumi config set aws:region us-east-1
pulumi config set region us-east-1
pulumi config set bootstrapRepository true
pulumi up
```

Push an image to the URL returned by `pulumi stack output
container_repository_url`, then create the service:

```bash
export IMAGE_URI="$(pulumi stack output container_repository_url):demo"
export REGISTRY_HOST="${IMAGE_URI%%/*}"
aws ecr get-login-password --region us-east-1 | \
  docker login --username AWS --password-stdin "$REGISTRY_HOST"
docker tag YOUR_LOCAL_IMAGE "$IMAGE_URI"
docker push "$IMAGE_URI"
pulumi config set bootstrapRepository false
pulumi config set imageUri "$IMAGE_URI"
pulumi config set --secret dbPassword 'choose-a-password'
pulumi preview
pulumi up
```

AWS outputs include `coffee_service_uri`, `database_name`,
`database_host`, `orders_topic`, and `orders_subscription`.

After validation, remove the resources with `pulumi destroy`. The Cloud SQL
instance and Cloud Run service have deletion protection disabled for this
cookbook example.

The source reference is
`third_party/terradart/cookbook/single-project-app/`.
