// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The location of Google Cloud Storage dataset.
class const GoogleCloudStorageLocationResponse({
  /// Specify the bucketName of Google Cloud Storage. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? bucketName,

  /// Specify the file name of dataset. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// Specify the folder path of dataset. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? folderPath,

  /// Type of dataset storage location.
  /// Expected value is 'GoogleCloudStorageLocation'.
  required final pulumi.Input<String> type,

  /// Specify the version of Google Cloud Storage. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'fileName': ?fileName,
      'folderPath': ?folderPath,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        (value) => value,
      ),
      fileName: pulumi.decodeOptionalInput(map['fileName'], (value) => value),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
    );
  }
}
