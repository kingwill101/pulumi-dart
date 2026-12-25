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

## Import

```bash
pulumi import appwrite:index/projectOauthProvider:ProjectOauthProvider github project-id/github
```

## Destroy

```bash
pulumi destroy --yes
```

## Assets

The Apple provider example reads the included placeholder `AuthKey_P4000000N8.p8`; replace it with your real Apple developer key before deploying.
