import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_services/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectServicesStack extends pulumi.Stack {
  AppwriteProjectServicesStack() {
    final example = appwrite.ProjectServices(
      'example',
      args: appwrite.ProjectServicesArgs(
        account: false.output(),
        storage: false.output(),
        messaging: false.output(),
        tablesdb: true.output(),
        functions: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
