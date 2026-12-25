import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mongo_specifications/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoSpecificationsDataStack extends pulumi.Stack {
  AppwriteMongoSpecificationsDataStack() {
    final available = appwrite.getMongoSpecificationsOutput(
      appwrite.GetMongoSpecificationsArgs(),
    );

    registerOutputs(<String, Object?>{
      'specifications': available.apply((r) => r.specifications),
    });
  }
}
