# Tablesdb Row (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_tablesdb_row/resource.tf` in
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
- `usersId`
- `nameId`
- `emailId`
- `aliceId`

## Import

```bash
pulumi import appwrite:index/tablesdbRow:TablesdbRow alice <database-id>/<table-id>/<row-id>
```

## Destroy

```bash
pulumi destroy --yes
```
