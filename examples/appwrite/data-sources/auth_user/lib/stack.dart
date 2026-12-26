import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_auth_user/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAuthUserDataStack extends pulumi.Stack {
  AppwriteAuthUserDataStack() {
    final admin = appwrite.getAuthUserOutput(
      appwrite.GetAuthUserArgs(id: "64f2cd7e27bda9f23ab6".output()),
    );

    registerOutputs(<String, Object?>{
      'user_email': admin.apply((r) => r.email),
    });
  }
}
