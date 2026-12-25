# Function Deployment (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_function_deployment/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set appwrite:exampleId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `fromCodeId`
- `fromTemplateId`

## Destroy

```bash
pulumi destroy --yes
```
