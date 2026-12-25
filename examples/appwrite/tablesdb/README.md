# TablesDB (Dart)

This is a Dart-first example using `pulumi_appwrite` to create two Appwrite
TablesDB databases, ported from the Terraform example
`examples/resources/appwrite_tablesdb/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Databases are project-scoped, so configure the project credentials first:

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

- `mainDatabaseId`
- `stagingDatabaseId`

## Destroy

```bash
pulumi destroy --yes
```
