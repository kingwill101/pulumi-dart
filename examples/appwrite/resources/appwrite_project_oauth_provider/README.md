# Project Oauth Provider (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_project_oauth_provider/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:githubClientSecret <value>
pulumi config set --secret appwrite:googleClientSecret <value>
pulumi config set --secret appwrite:oidcClientSecret <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `githubId`
- `googleId`
- `oidcId`
- `appleId`

## Destroy

```bash
pulumi destroy --yes
```
