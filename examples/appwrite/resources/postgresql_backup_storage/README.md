# Postgresql Backup Storage (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_postgresql_backup_storage/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set appwrite:backupAccessKey <value>
pulumi config set --secret appwrite:backupSecretKey <value>
pulumi config set appwrite:r2AccessKey <value>
pulumi config set --secret appwrite:r2SecretKey <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `mainId`
- `offsiteId`
- `r2Id`

## Destroy

```bash
pulumi destroy --yes
```
