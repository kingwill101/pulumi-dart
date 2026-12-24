// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upload_file_info_response_migrationcenter_v1alpha1.dart';

/// Result data returned by getImportDataFile.
class const GetImportDataFileMigrationcenterV1alpha1Result({
  /// The timestamp when the file was created.
  final String? createTime,

  /// Optional. User-friendly display name. Maximum length is 256 characters.
  final String? displayName,

  /// The payload format.
  final String? format,

  /// The name of the file.
  final String? name,

  /// The state of the import data file.
  final String? state,

  /// Information about a file that is uploaded to a storage service.
  final UploadFileInfoResponseMigrationcenterV1alpha1? uploadFileInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'format': ?format,
      'name': ?name,
      'state': ?state,
      'uploadFileInfo': ?uploadFileInfo?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uploadFileInfo: pulumi.decodeNullableObject(
        map['uploadFileInfo'],
        UploadFileInfoResponseMigrationcenterV1alpha1.fromMap,
      ),
    );
  }
}
