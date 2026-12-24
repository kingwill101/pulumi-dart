// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagecache_get_auto_import_job_args_doc}
/// Arguments for getAutoImportJob.
/// {@endtemplate}
/// {@macro pulumi_storagecache_get_auto_import_job_args_doc}
class const GetAutoImportJobArgs({
  /// Name for the AML file system. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  required final pulumi.Input<String> amlFilesystemName,

  /// Name for the auto import job. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  required final pulumi.Input<String> autoImportJobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amlFilesystemName': amlFilesystemName,
      'autoImportJobName': autoImportJobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amlFilesystemName: pulumi.decodeInput(
        map['amlFilesystemName'],
        pulumi.decodeString,
      ),
      autoImportJobName: pulumi.decodeInput(
        map['autoImportJobName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
