# Site (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_site/resource.tf` in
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

- `landingPageId`
- `dashboardId`
- `docsId`

## Import

```bash
pulumi import appwrite:index/site:Site example 64f2cf04267f49939e93
```

## Destroy

```bash
pulumi destroy --yes
```
