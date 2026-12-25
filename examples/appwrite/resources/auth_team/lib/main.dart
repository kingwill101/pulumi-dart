import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_auth_team/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAuthTeamStack extends pulumi.Stack {
  AppwriteAuthTeamStack() {
    final engineering = appwrite.AuthTeam(
      'engineering',
      args: appwrite.AuthTeamArgs(name: "engineering".output()),
    );

    final marketing = appwrite.AuthTeam(
      'marketing',
      args: appwrite.AuthTeamArgs(
        name: "marketing".output(),
        roles: ["owner", "editor"].output(),
      ),
    );

    final support = appwrite.AuthTeam(
      'support',
      args: appwrite.AuthTeamArgs(
        name: "support".output(),
        prefs: jsonEncode({
          "timezone": "Europe/Amsterdam",
          "sla": {"response_hours": 4},
        }).output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'engineeringId': engineering.authTeamId,
      'marketingId': marketing.authTeamId,
      'supportId': support.authTeamId,
    });
  }
}
