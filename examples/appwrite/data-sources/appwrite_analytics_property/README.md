# Analytics Property (Data Source, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `data-sources/appwrite_analytics_property/data-source.tf` in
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

- `website_analytics_origins`

## Destroy

```bash
pulumi destroy --yes
```
