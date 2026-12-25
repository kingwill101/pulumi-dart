# Webhook (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_webhook/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:webhookPassword <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `orderCreatedId`
- `userEventsId`
- `authenticatedId`

## Import

```bash
pulumi import appwrite:index/webhook:Webhook order_created <webhook-id>
```

## Destroy

```bash
pulumi destroy --yes
```
