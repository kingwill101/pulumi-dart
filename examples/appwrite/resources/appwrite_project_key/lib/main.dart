import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_key/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectKeyStack extends pulumi.Stack {
  AppwriteProjectKeyStack() {
    final deployments = appwrite.ProjectKey(
      'deployments',
      args: appwrite.ProjectKeyArgs(
        projectKeyId: "deployments".output(),
        projectId: "project-id".output(),
        organizationId: "organization-id".output(),
        name: "Deployment automation".output(),
        scopes: [
          "functions.read",
          "functions.write",
          "sites.read",
          "sites.write",
        ].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'deploymentsId': deployments.projectKeyId,
    });
  }
}
