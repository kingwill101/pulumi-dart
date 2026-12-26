import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_organization_installation/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteOrganizationInstallationStack extends pulumi.Stack {
  AppwriteOrganizationInstallationStack() {
    final config = pulumi.Config('appwrite');

    final ci = appwrite.OrganizationInstallation(
      'ci',
      args: appwrite.OrganizationInstallationArgs(
        appId: config.require('ciAppId').output(),
        authorizationDetails: jsonEncode([
          {
            "type": "project",
            "identifiers": ["website", "api"],
          }.output(),
        ]).output(),
      ),
    );

    registerOutputs(<String, Object?>{'ciId': ci.appId});
  }
}
