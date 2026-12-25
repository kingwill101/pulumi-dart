# Auth Team Membership (Resource, Dart)

This is a Dart-first example using `pulumi_appwrite`, ported from the
Terraform example `resources/appwrite_auth_team_membership/resource.tf` in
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

- `engineeringId`
- `janeId`
- `janeAuthTeamMembershipId`
- `contractorId`

## Import

```bash
pulumi import appwrite:index/authTeamMembership:AuthTeamMembership jane <team-id>/<membership-id>
```

## Destroy

```bash
pulumi destroy --yes
```
