# Messaging Provider (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_messaging_provider/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set appwrite:awsAccessKeyId <value>
pulumi config set --secret appwrite:awsSecretAccessKey <value>
pulumi config set --secret appwrite:sendgridApiKey <value>
pulumi config set --secret appwrite:smtpPassword <value>
pulumi config set appwrite:twilioAccountSid <value>
pulumi config set --secret appwrite:twilioAuthToken <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `sendgridId`
- `smtpId`
- `twilioId`
- `fcmId`
- `sesId`
- `appwrite_Id`

## Import

```bash
pulumi import appwrite:index/messagingProvider:MessagingProvider sendgrid <provider-id>
```

## Destroy

```bash
pulumi destroy --yes
```

## Assets

The Firebase provider example reads the included placeholder `firebase-service-account.json`; replace it with your real Firebase service-account credentials before deploying.
