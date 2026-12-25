# Postgresql Extension (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_postgresql_extension/resource.tf` in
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

- `mainId`
- `postgisId`
- `pgTrgmId`
- `available_extensions`

## Import

```bash
pulumi import appwrite:index/postgresqlExtension:PostgresqlExtension postgis <database-id>/postgis
```

## Destroy

```bash
pulumi destroy --yes
```
