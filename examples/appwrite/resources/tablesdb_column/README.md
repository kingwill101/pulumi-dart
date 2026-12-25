# Tablesdb Column (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_tablesdb_column/resource.tf` in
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
- `postsId`
- `nameId`
- `emailId`
- `ageId`
- `activeId`
- `scoreId`
- `roleId`
- `joinedAtId`
- `tagsId`
- `locationId`
- `authorId`

## Import

```bash
pulumi import appwrite:index/tablesdbColumn:TablesdbColumn name <database-id>/<table-id>/<column-key>
```

## Destroy

```bash
pulumi destroy --yes
```
