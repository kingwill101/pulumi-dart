# Domain (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_domain/resource.tf` in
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

- `exampleId`

## Import

```bash
pulumi import appwrite:index/domain:Domain example organization-id/5ababd603b22780302dd8d83498e5172
```

## Destroy

```bash
pulumi destroy --yes
```
