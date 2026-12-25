# Domain Record (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_domain_record/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:organizationId <your-organization-id>
pulumi config set --secret appwrite:organizationApiKey <your-organization-api-key>
pulumi config set appwrite:exampleId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `wwwId`
- `mailId`
- `sipId`
- `spfId`

## Destroy

```bash
pulumi destroy --yes
```
