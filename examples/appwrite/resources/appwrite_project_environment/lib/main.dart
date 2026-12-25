import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_environment/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectEnvironmentStack extends pulumi.Stack {
  AppwriteProjectEnvironmentStack() {
    final staging = appwrite.ProjectEnvironment(
      'staging',
      args: appwrite.ProjectEnvironmentArgs(
        projectEnvironmentId: "staging".output(),
        name: "Staging".output(),
        resources: [
          "database",
          "table",
          "column",
          "index",
          "bucket",
          "function",
          "environment-variable",
        ].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'stagingId': staging.projectEnvironmentId,
    });
  }
}
