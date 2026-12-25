# Project (Data Source, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `data-sources/appwrite_project/data-source.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:organizationId <your-organization-id>
pulumi config set --secret appwrite:organizationApiKey <your-organization-api-key>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `production_region`

## Destroy

```bash
pulumi destroy --yes
```
