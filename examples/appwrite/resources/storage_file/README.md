# Storage File (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_storage_file/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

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

- `assetsId`
- `logoId`
- `configId`

## Import

```bash
pulumi import appwrite:index/storageFile:StorageFile logo <bucket-id>/<file-id>
```

## Destroy

```bash
pulumi destroy --yes
```

## Assets

The example uploads the included `assets/logo.png` and `assets/config.json`; replace them with your own files.
