# Organization Membership (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_organization_membership/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:organizationId <your-organization-id>
pulumi config set --secret appwrite:organizationApiKey <your-organization-api-key>
pulumi config set appwrite:janeUserId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `janeId`
- `financeId`

## Import

```bash
pulumi import appwrite:index/organizationMembership:OrganizationMembership jane organization-id/membership-id
```

## Destroy

```bash
pulumi destroy --yes
```
