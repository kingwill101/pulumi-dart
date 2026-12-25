# Site Variable (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_site_variable/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set appwrite:dashboardId <value>
pulumi config set --secret appwrite:secretKey <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `apiUrlId`
- `secretKeyId`

## Import

```bash
pulumi import appwrite:index/siteVariable:SiteVariable example 64f2cf04267f49939e93/69da26209a91a11035a8
```

## Destroy

```bash
pulumi destroy --yes
```
