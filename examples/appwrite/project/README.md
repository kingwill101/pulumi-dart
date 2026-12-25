# Project (Dart)

This is a Dart-first example using `pulumi_appwrite` to create an Appwrite
project, ported from the Terraform example
`examples/resources/appwrite_project/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Creating a project is organization-scoped, so configure the organization
credentials first:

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

- `projectId`
- `name`
- `region`

## Destroy

```bash
pulumi destroy --yes
```
