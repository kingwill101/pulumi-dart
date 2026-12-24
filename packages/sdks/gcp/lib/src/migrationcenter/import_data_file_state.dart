// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_data_file_upload_file_info.dart';

/// Input properties used for looking up and filtering ImportDataFile resources.
class const ImportDataFileState({
  /// The timestamp when the file was created.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? format,

  /// The ID of the new data file.
  final pulumi.Input<String?>? importDataFileId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? importJob,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The name of the file.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The state of the import data file.
  /// Possible values:
  /// CREATING
  /// ACTIVE
  final pulumi.Input<String?>? state,

  /// A resource that contains a URI to which a data file can be uploaded.
  /// Structure is documented below.
  final pulumi.Input<List<ImportDataFileUploadFileInfo>?>? uploadFileInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'format': ?format,
      'importDataFileId': ?importDataFileId,
      'importJob': ?importJob,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'uploadFileInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportDataFileUploadFileInfo>,
            List<Map<String, dynamic>>
          >(
            uploadFileInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ImportDataFileUploadFileInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      importDataFileId: pulumi.decodeOptionalInput(
        map['importDataFileId'],
        pulumi.decodeString,
      ),
      importJob: pulumi.decodeOptionalInput(
        map['importJob'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uploadFileInfos: pulumi.decodeOptionalInput(
        map['uploadFileInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportDataFileUploadFileInfo.fromMap,
        ),
      ),
    );
  }
}
