# Firebase App Backend

Pulumi Dart port of the Terradart `firebase-app-backend` recipe. The default
GCP branch combines Firebase project initialization with a Firebase web app, a
native-mode Firestore database, a Cloud Storage bucket, and a Cloud Run v2
service. The AWS branch provides the same backend shape with S3, DynamoDB, and
App Runner.

All infrastructure is managed through the `pulumi_gcp` package. The original
Terradart recipe used both `hashicorp/google` and `hashicorp/google-beta`; the
Pulumi GCP provider exposes the Firebase resources used here through the same
provider package.

While this port is being developed in this repository, `pubspec.yaml` points
at the checked-out Pulumi core and GCP SDK packages. Its dependency override
keeps both local packages on the same Pulumi core version.

## Prerequisites

- Dart SDK 3.11 or later
- Pulumi CLI and `pulumi-language-dart` on `PATH`
- A Google Cloud project with credentials configured, for example with
  `gcloud auth application-default login`

## Run

From this directory:

```bash
dart pub get
pulumi stack init dev
pulumi config set gcp:project my-project-id
pulumi config set gcp:region asia-northeast1
pulumi preview
pulumi up
```

To run the AWS implementation, bootstrap its ECR repository, push an image,
and then create the App Runner service:

```bash
pulumi stack init aws-dev
pulumi config set provider aws
pulumi config set aws:region us-east-1
pulumi config set region us-east-1
pulumi config set bootstrapRepository true
pulumi up
```

Push an image to the URL returned by `pulumi stack output
container_repository_url`, then run the service update with that exact image:

```bash
export IMAGE_URI="$(pulumi stack output container_repository_url):demo"
export REGISTRY_HOST="${IMAGE_URI%%/*}"
aws ecr get-login-password --region us-east-1 | \
  docker login --username AWS --password-stdin "$REGISTRY_HOST"
docker tag YOUR_LOCAL_IMAGE "$IMAGE_URI"
docker push "$IMAGE_URI"
pulumi config set bootstrapRepository false
pulumi config set imageUri "$IMAGE_URI"
pulumi preview
pulumi up
```

The AWS outputs are `upload_bucket_name`, `document_store_name`,
`backend_service_uri`, and `container_repository_url`. This is an AWS-native
backend equivalent; it does not create Firebase resources.

Useful values are exposed as Pulumi stack outputs:

```bash
pulumi stack output firebase_app_id
pulumi stack output upload_bucket_name
pulumi stack output backend_service_uri
```

Clean up the resources with:

```bash
pulumi destroy
```

The source recipe is available at
`../../third_party/terradart/cookbook/firebase-app-backend/`.
