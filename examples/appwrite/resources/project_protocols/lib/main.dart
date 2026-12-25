import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_protocols/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectProtocolsStack extends pulumi.Stack {
  AppwriteProjectProtocolsStack() {
    final example = appwrite.ProjectProtocols(
      'example',
      args: appwrite.ProjectProtocolsArgs(
        graphql: false.output(),
        websocket: false.output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
