# Proxy Rule (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_proxy_rule/resource.tf` in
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

- `exampleId`
- `exampleProxyRuleId`
- `apiId`
- `apexId`
- `inboundMailId`

## Import

```bash
pulumi import appwrite:index/proxyRule:ProxyRule example project-id/d9b2824f455601ef3ff9f8147c5f186c
```

## Destroy

```bash
pulumi destroy --yes
```
