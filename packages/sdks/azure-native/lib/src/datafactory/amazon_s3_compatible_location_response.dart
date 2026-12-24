// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The location of Amazon S3 Compatible dataset.
class const AmazonS3CompatibleLocationResponse({
  /// Specify the bucketName of Amazon S3 Compatible. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? bucketName,

  /// Specify the file name of dataset. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// Specify the folder path of dataset. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? folderPath,

  /// Type of dataset storage location.
  /// Expected value is 'AmazonS3CompatibleLocation'.
  required final pulumi.Input<String> type,

  /// Specify the version of Amazon S3 Compatible. Type: string (or Expression with resultType string).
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
