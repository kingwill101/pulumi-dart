import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_storage_file/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteStorageFileStack extends pulumi.Stack {
  AppwriteStorageFileStack() {
    final assets = appwrite.StorageBucket(
      'assets',
      args: appwrite.StorageBucketArgs(name: "assets".output()),
    );

    final logo = appwrite.StorageFile(
      'logo',
      args: appwrite.StorageFileArgs(
        bucketId: assets.storageBucketId,
        name: "logo.png".output(),
        filePath: "assets/logo.png".output(),
      ),
    );

    final config = appwrite.StorageFile(
      'config',
      args: appwrite.StorageFileArgs(
        bucketId: assets.storageBucketId,
        name: "config.json".output(),
        filePath: "assets/config.json".output(),
        permissions: ["read(\"any\")"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'assetsId': assets.storageBucketId,
      'logoId': logo.storageFileId,
      'configId': config.storageFileId,
    });
  }
}
