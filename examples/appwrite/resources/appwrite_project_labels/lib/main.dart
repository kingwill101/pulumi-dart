import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_labels/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectLabelsStack extends pulumi.Stack {
  AppwriteProjectLabelsStack() {
    final example = appwrite.ProjectLabels(
      'example',
      args: appwrite.ProjectLabelsArgs(labels: ["production", "eu"].output()),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
