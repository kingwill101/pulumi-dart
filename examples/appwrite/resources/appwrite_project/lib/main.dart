import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectStack extends pulumi.Stack {
  AppwriteProjectStack() {
    final example = appwrite.Project(
      'example',
      args: appwrite.ProjectArgs(
        projectId: "example-project".output(),
        name: "Example Project".output(),
        region: "fra".output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
