# Auth User Target (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_auth_user_target/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:janeDeviceToken <value>
pulumi config set appwrite:smtpId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `janeId`
- `janeAlertsId`
- `janePhoneId`
- `janeDeviceId`
- `incidentsId`
- `janeAlertsMessagingSubscriberId`

## Import

```bash
pulumi import appwrite:index/authUserTarget:AuthUserTarget jane_alerts <user-id>/<target-id>
```

## Destroy

```bash
pulumi destroy --yes
```
