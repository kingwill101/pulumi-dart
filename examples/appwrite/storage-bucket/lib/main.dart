import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `examples/resources/appwrite_storage_bucket/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteStorageBucketStack extends pulumi.Stack {
  AppwriteStorageBucketStack() {
    final uploads = appwrite.StorageBucket(
      'uploads',
      args: appwrite.StorageBucketArgs(name: 'uploads'.output()),
    );

    final images = appwrite.StorageBucket(
      'images',
      args: appwrite.StorageBucketArgs(
        name: 'images'.output(),
        maximumFileSize: 10485760.output(),
        allowedFileExtensions: ['jpg', 'png', 'webp', 'gif'].output(),
        compression: 'gzip'.output(),
        transformations_: true.output(),
      ),
    );

    final documents = appwrite.StorageBucket(
      'documents',
      args: appwrite.StorageBucketArgs(
        name: 'documents'.output(),
        fileSecurity: true.output(),
        encryption: true.output(),
        antivirus: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'uploadsBucketId': uploads.storageBucketId,
      'imagesBucketId': images.storageBucketId,
      'documentsBucketId': documents.storageBucketId,
    });
  }
}
