# Firestore Seeded Data

Pulumi Dart port of the Terradart `firestore-seeded-data` recipe. With
`provider=gcp`, it creates a native-mode Firestore database, seeds 11 small
master-data documents across four collections, creates a composite index, and
configures a daily backup schedule with seven-day retention. With
`provider=aws`, the same document contract is stored in a DynamoDB table with
point-in-time recovery enabled.

The Pulumi GCP provider accepts Firestore document fields as the Firestore REST
API's type-discriminated JSON string. The local `FirestoreFields` helper keeps
the source recipe's support for booleans, integers, doubles, timestamps,
nested maps, arrays, references, and geo-points.

## Run

From this directory:

```bash
dart pub get
pulumi stack init dev
pulumi config set provider gcp
pulumi config set gcp:project my-project-id
pulumi config set gcp:region asia-northeast1
pulumi preview
pulumi up
```

The AWS variant needs only AWS credentials and a region:

```bash
pulumi config set provider aws
pulumi config set aws:region us-east-1
pulumi config set region us-east-1
pulumi config set tableName cookbook-documents
pulumi preview
pulumi up
```

The AWS table stores each document as a native DynamoDB item. Its partition key
is `document_id`, and the original collection and fields are retained in the
item so the seed data remains inspectable without Firestore.

The composite index is the slowest operation and may take several minutes to
become ready. The documents should create in parallel within seconds.

To inspect the seeded documents, use the Firestore REST API because the
`gcloud firestore` command has no document-level list operation:

```bash
token=$(gcloud auth application-default print-access-token)
curl -s -H "Authorization: Bearer $token" \
  "https://firestore.googleapis.com/v1/projects/$GCP_PROJECT_ID/databases/(default)/documents/feature_flags"
```

Clean up with:

```bash
pulumi destroy
```

The source recipe is available at
`../../third_party/terradart/cookbook/firestore-seeded-data/`.
