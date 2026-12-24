// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagecache_get_import_job_args_doc}
/// Arguments for getImportJob.
/// {@endtemplate}
/// {@macro pulumi_storagecache_get_import_job_args_doc}
class const GetImportJobArgs({
  /// Name for the AML file system. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  required final pulumi.Input<String> amlFilesystemName,

  /// Name for the import job. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  required final pulumi.Input<String> importJobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amlFilesystemName': amlFilesystemName,
      'importJobName': importJobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amlFilesystemName: pulumi.decodeInput(
        map['amlFilesystemName'],
        pulumi.decodeString,
      ),
      importJobName: pulumi.decodeInput(
        map['importJobName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
