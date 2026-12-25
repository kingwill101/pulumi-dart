# Function Variable (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_function_variable/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set appwrite:helloWorldId <value>
pulumi config set --secret appwrite:secretKey <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `apiUrlId`
- `secretKeyId`

## Destroy

```bash
pulumi destroy --yes
```
