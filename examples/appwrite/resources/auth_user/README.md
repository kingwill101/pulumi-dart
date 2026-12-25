# Auth User (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_auth_user/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:adminPassword <value>
pulumi config set --secret appwrite:migratedPasswordHash <value>
pulumi config set --secret appwrite:userPassword <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `johnId`
- `adminId`
- `janeId`
- `migratedId`

## Import

```bash
pulumi import appwrite:index/authUser:AuthUser john <user-id>
```

## Destroy

```bash
pulumi destroy --yes
```
