# Messaging Subscriber (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_messaging_subscriber/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set appwrite:janeId <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `announcementsId`
- `janeNewsletterId`
- `janeNewsletterMessagingSubscriberId`

## Import

```bash
pulumi import appwrite:index/messagingSubscriber:MessagingSubscriber jane_newsletter <topic-id>/<subscriber-id>
```

## Destroy

```bash
pulumi destroy --yes
```
