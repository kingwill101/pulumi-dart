import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_storage_file_token/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteStorageFileTokenStack extends pulumi.Stack {
  AppwriteStorageFileTokenStack() {
    final reports = appwrite.StorageBucket(
      'reports',
      args: appwrite.StorageBucketArgs(name: "reports".output()),
    );

    final report = appwrite.StorageFile(
      'report',
      args: appwrite.StorageFileArgs(
        bucketId: reports.storageBucketId,
        name: "report.pdf".output(),
        filePath: "reports/report.pdf".output(),
      ),
    );

    final reportStorageFileToken = appwrite.StorageFileToken(
      'report',
      args: appwrite.StorageFileTokenArgs(
        bucketId: reports.storageBucketId,
        fileId: report.storageFileId,
        expire: "2030-01-01T00:00:00Z".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'reportsId': reports.storageBucketId,
      'reportId': report.storageFileId,
      'reportStorageFileTokenId': reportStorageFileToken.fileId,
    });
  }
}
