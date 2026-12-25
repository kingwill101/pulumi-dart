import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_storage_bucket/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteStorageBucketDataStack extends pulumi.Stack {
  AppwriteStorageBucketDataStack() {
    final uploads = appwrite.getStorageBucketOutput(
      appwrite.GetStorageBucketArgs(id: "uploads".output()),
    );

    registerOutputs(<String, Object?>{
      'bucket_name': uploads.apply((r) => r.name),
    });
  }
}
