// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrationcenter_import_data_file_import_data_file_args_doc}
/// The set of arguments for ImportDataFile.
/// {@endtemplate}
/// {@macro pulumi_migrationcenter_import_data_file_import_data_file_args_doc}
class const ImportDataFileArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-friendly display name. Maximum length is 63 characters.
  final pulumi.Input<String?>? displayName,

  /// Possible values:
  /// IMPORT_JOB_FORMAT_RVTOOLS_XLSX
  /// IMPORT_JOB_FORMAT_RVTOOLS_CSV
  /// IMPORT_JOB_FORMAT_EXPORTED_AWS_CSV
  /// IMPORT_JOB_FORMAT_EXPORTED_AZURE_CSV
  /// IMPORT_JOB_FORMAT_STRATOZONE_CSV
  /// IMPORT_JOB_FORMAT_DATABASE_ZIP
  required final pulumi.Input<String> format,

  /// The ID of the new data file.
  required final pulumi.Input<String> importDataFileId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> importJob,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'format': format,
      'importDataFileId': importDataFileId,
      'importJob': importJob,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      importDataFileId: pulumi.decodeInput(
        map['importDataFileId'],
        pulumi.decodeString,
      ),
      importJob: pulumi.decodeInput(map['importJob'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
