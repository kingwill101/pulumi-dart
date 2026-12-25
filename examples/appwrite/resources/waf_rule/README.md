# Waf Rule (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_waf_rule/resource.tf` in
`appwrite/terraform-provider-appwrite`.

Configure the provider first:

```bash
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:projectId <your-project-id>
pulumi config set --secret appwrite:apiKey <your-api-key>
pulumi config set --secret appwrite:stagingPassword <value>
```

## Deploy

```bash
pulumi up
```

## Outputs

- `officeId`
- `blockScrapersId`
- `signInLimitId`
- `challengeOutsideEuId`
- `stagingPasswordId`

## Import

```bash
pulumi import appwrite:index/wafRule:WafRule example project-id/block-scrapers
```

## Destroy

```bash
pulumi destroy --yes
```
