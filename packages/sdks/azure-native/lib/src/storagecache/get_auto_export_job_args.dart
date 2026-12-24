// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagecache_get_auto_export_job_args_doc}
/// Arguments for getAutoExportJob.
/// {@endtemplate}
/// {@macro pulumi_storagecache_get_auto_export_job_args_doc}
class const GetAutoExportJobArgs({
  /// Name for the AML file system. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  required final pulumi.Input<String> amlFilesystemName,

  /// Name for the auto export job. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  required final pulumi.Input<String> autoExportJobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amlFilesystemName': amlFilesystemName,
      'autoExportJobName': autoExportJobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amlFilesystemName: pulumi.decodeInput(
        map['amlFilesystemName'],
        pulumi.decodeString,
      ),
      autoExportJobName: pulumi.decodeInput(
        map['autoExportJobName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
