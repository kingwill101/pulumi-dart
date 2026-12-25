# Project Variable (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_project_variable/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:stripeSecretKey <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `apiUrlId`
- `stripeKeyId`

## Import

```bash
pulumi import appwrite:index/projectVariable:ProjectVariable example 69da24c7747e5c2cdfc4
```

## Destroy

```bash
pulumi destroy --yes
```
