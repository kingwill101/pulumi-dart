# Analytics Property (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_analytics_property/resource.tf` in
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

- `websiteId`
- `appId`

## Import

```bash
pulumi import appwrite:index/analyticsProperty:AnalyticsProperty website project-id/website
```

## Destroy

```bash
pulumi destroy --yes
```
