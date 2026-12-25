# Function (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_function/resource.tf` in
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

- `helloWorldId`
- `scheduledId`
- `hourlyId`
- `eventDrivenId`

## Import

```bash
pulumi import appwrite:index/function:Function example 64f2cd7e27bda9f23ab6
```

## Destroy

```bash
pulumi destroy --yes
```
