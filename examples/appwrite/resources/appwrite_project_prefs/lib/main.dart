import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_prefs/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectPrefsStack extends pulumi.Stack {
  AppwriteProjectPrefsStack() {
    final example = appwrite.ProjectPrefs(
      'example',
      args: appwrite.ProjectPrefsArgs(
        prefs: jsonEncode({"theme": "dark", "support": "support@example.com"})
            .output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
