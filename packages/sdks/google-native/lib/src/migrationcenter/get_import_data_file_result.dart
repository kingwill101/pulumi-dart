// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upload_file_info_response.dart';

/// Result data returned by getImportDataFile.
class const GetImportDataFileResult({
  /// The timestamp when the file was created.
  final String? createTime,

  /// User-friendly display name. Maximum length is 63 characters.
  final String? displayName,

  /// The payload format.
  final String? format,

  /// The name of the file.
  final String? name,

  /// The state of the import data file.
  final String? state,

  /// Information about a file that is uploaded to a storage service.
  final UploadFileInfoResponse? uploadFileInfo,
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
        UploadFileInfoResponse.fromMap,
      ),
    );
  }
}
