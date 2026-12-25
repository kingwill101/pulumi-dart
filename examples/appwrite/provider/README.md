# Provider (Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `examples/provider/provider.tf` in
`appwrite/terraform-provider-appwrite`. It configures an explicit provider
instance from stack configuration and binds a storage bucket to it.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set appwrite:organizationId <your-organization-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:organizationApiKey <your-organization-api-key>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `bucketId`
- `bucketName`

## Destroy

```bash
pulumi destroy --yes
```
