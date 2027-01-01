# remote-backend

This Pulumi Dart recipe creates a versioned state bucket. Set `provider` to
`gcp` for Google Cloud Storage or `aws` for Amazon S3. Pulumi backend selection
is a CLI concern, so the recipe keeps the bucket as a small standalone stack
and documents the state migration separately.

The bucket uses uniform bucket level access and `forceDestroy: false`. Keep it
long lived; state objects should prevent an accidental delete. Retire the
bucket only after moving every stack that uses it and deliberately removing
the protection from the program.

## Bootstrap the bucket

Run the stack from a temporary local backend first:

```bash
dart pub get
pulumi login file:///path/to/local/pulumi-state
pulumi stack init dev
pulumi config set provider gcp
pulumi config set gcp:project YOUR_PROJECT_ID
pulumi config set gcp:region asia-northeast1
pulumi preview
pulumi up
```

For AWS, use the same stack with an AWS region and a globally unique bucket
name:

```bash
pulumi config set provider aws
pulumi config set aws:region us-east-1
pulumi config set region us-east-1
pulumi config set bucketName YOUR_UNIQUE_S3_BUCKET_NAME
pulumi preview
pulumi up
```

The default GCS bucket name is `YOUR_PROJECT_ID-tfstate`. The default S3 name
includes the Pulumi stack name. Override either with:

```bash
pulumi config set bucketName YOUR_BUCKET_NAME
```

## Move the stack to GCS or S3

Export the stack state, log in to the GCS backend, and import the state into
the same stack name:

```bash
pulumi stack export > stack.json
pulumi login gs://YOUR_BUCKET_NAME/pulumi-state       # GCP
# pulumi login s3://YOUR_BUCKET_NAME/pulumi-state    # AWS
pulumi stack init dev
pulumi stack import < stack.json
```

Once the backend is configured, point other Pulumi projects at the same backend
with the matching `gs://` or `s3://` URL. Each stack keeps its own Pulumi state
record under the backend prefix.

The source reference is
`third_party/terradart/cookbook/remote-backend/`.
