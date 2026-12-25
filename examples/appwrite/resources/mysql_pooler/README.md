# Mysql Pooler (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_mysql_pooler/resource.tf` in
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
- `mainMysqlPoolerId`

## Import

```bash
pulumi import appwrite:index/mysqlPooler:MysqlPooler main <database-id>
```

## Destroy

```bash
pulumi destroy --yes
```
