# Project Platform (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_project_platform/resource.tf` in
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

- `webId`
- `previewsId`
- `androidId`
- `iosId`
- `linuxId`
- `windowsId`

## Import

```bash
pulumi import appwrite:index/projectPlatform:ProjectPlatform example project-id/6a1f0c2e000b3d7e9f42
```

## Destroy

```bash
pulumi destroy --yes
```
