# Pulumi Dart Cookbook

Runnable Pulumi Dart examples and recipes live here.

The Terradart cookbook used as the porting reference is checked out locally at
`third_party/terradart/cookbook/`.

See [PORTING_STATUS.md](PORTING_STATUS.md) for the current provider coverage
assessment and recommended port order.

The ported recipes are [firebase-app-backend](firebase-app-backend/),
[firestore-seeded-data](firestore-seeded-data/),
[single-project-app](single-project-app/), [remote-backend](remote-backend/),
and [lunch-concierge](lunch-concierge/).

## Provider selection

Every recipe accepts the same top-level `provider` setting. It defaults to
`gcp` to preserve the original Terradart behavior:

```bash
pulumi config set provider aws   # or gcp
```

The AWS branches use native AWS equivalents and are designed to run without a
Google Cloud project or GCP billing. The mapping is deliberately explicit:

| Recipe | GCP implementation | AWS implementation |
| --- | --- | --- |
| `remote-backend` | Cloud Storage | S3 with versioning |
| `firestore-seeded-data` | Firestore documents and indexes | DynamoDB table and items |
| `firebase-app-backend` | Firebase, Firestore, Cloud Storage, Cloud Run | S3, DynamoDB, and App Runner |
| `single-project-app` | Cloud SQL, Pub/Sub, Cloud Run, Monitoring | RDS, SNS/SQS, and App Runner |
| `lunch-concierge` | Cloud SQL, Artifact Registry, Cloud Run, Vertex AI | RDS, ECR, App Runner, and a deterministic stub AI mode |

The shared contracts and provider-specific implementations live in
[`components/`](components/). Recipe stacks compose those resource classes so
the application wiring stays separate from the provider resources.
