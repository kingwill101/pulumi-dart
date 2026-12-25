# Storage Buckets (Dart)

This is a Dart-first example using `pulumi_appwrite` to create three Appwrite
storage buckets, ported from the Terraform example
`examples/resources/appwrite_storage_bucket/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Buckets are project-scoped, so configure the project credentials first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `uploadsBucketId`
- `imagesBucketId`
- `documentsBucketId`

## Destroy

```bash
pulumi destroy --yes
```
