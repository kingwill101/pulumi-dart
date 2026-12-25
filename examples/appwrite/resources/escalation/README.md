# Escalation (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_escalation/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:organizationId <your-organization-id>
pulumi config set --secret appwrite:organizationApiKey <your-organization-api-key>
pulumi config set appwrite:onCallUserId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `onCallId`

## Import

```bash
pulumi import appwrite:index/escalation:Escalation on_call organization-id/on-call
```

## Destroy

```bash
pulumi destroy --yes
```
