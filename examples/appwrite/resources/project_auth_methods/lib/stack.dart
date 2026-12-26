import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_auth_methods/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectAuthMethodsStack extends pulumi.Stack {
  AppwriteProjectAuthMethodsStack() {
    final example = appwrite.ProjectAuthMethods(
      'example',
      args: appwrite.ProjectAuthMethodsArgs(
        emailPassword: true.output(),
        invites: true.output(),
        jwt: true.output(),
        magicUrl: false.output(),
        emailOtp: false.output(),
        anonymous: false.output(),
        phone: false.output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
