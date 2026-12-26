import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_auth_team_installation/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAuthTeamInstallationStack extends pulumi.Stack {
  AppwriteAuthTeamInstallationStack() {
    final acme = appwrite.AuthTeam(
      'acme',
      args: appwrite.AuthTeamArgs(name: "Acme".output()),
    );

    final reports = appwrite.App(
      'reports',
      args: appwrite.AppArgs(
        name: "Reports".output(),
        redirectUris: ["https://reports.example.com/oauth/callback"].output(),
        installationScopes: ["reports.read"].output(),
      ),
    );

    final reportsAuthTeamInstallation = appwrite.AuthTeamInstallation(
      'reports',
      args: appwrite.AuthTeamInstallationArgs(
        teamId: acme.authTeamId,
        appId: reports.appId,
        authorizationDetails: jsonEncode([
          {
            "type": "workspace",
            "ids": ["sales"],
          }.output(),
        ]).output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'acmeId': acme.authTeamId,
      'reportsId': reports.appId,
      'reportsAuthTeamInstallationId': reportsAuthTeamInstallation.appId,
    });
  }
}
