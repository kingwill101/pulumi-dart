# Monitor (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_monitor/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:healthToken <value>
pulumi config set appwrite:onCallId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `apiId`
- `databaseId`
- `bandwidthId`

## Import

```bash
pulumi import appwrite:index/monitor:Monitor api project-id/api-health
```

## Destroy

```bash
pulumi destroy --yes
```
