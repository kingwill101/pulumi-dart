# Domain Nameservers Verification (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_domain_nameservers_verification/resource.tf` in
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
- `exampleDomainNameserversVerificationId`
- `wwwId`

## Destroy

```bash
pulumi destroy --yes
```
