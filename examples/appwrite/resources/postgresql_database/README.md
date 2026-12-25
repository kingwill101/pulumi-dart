# Postgresql Database (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_postgresql_database/resource.tf` in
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
- `productionId`
- `developmentId`
- `analyticsId`

## Import

```bash
pulumi import appwrite:index/postgresqlDatabase:PostgresqlDatabase main <database-id>
```

## Destroy

```bash
pulumi destroy --yes
```
