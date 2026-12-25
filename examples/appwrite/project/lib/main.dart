import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `examples/resources/appwrite_project/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectStack extends pulumi.Stack {
  AppwriteProjectStack() {
    final project = appwrite.Project(
      'exampleProject',
      args: appwrite.ProjectArgs(
        projectId: 'example-project'.output(),
        name: 'Example Project'.output(),
        region: 'fra'.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'projectId': project.projectId,
      'name': project.name,
      'region': project.region,
    });
  }
}
