// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of S3WordsList
class const S3WordsListResponse({
  /// Property bucketName
  final pulumi.Input<String?>? bucketName,

  /// Property objectKey
  final pulumi.Input<String?>? objectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'objectKey': ?objectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      objectKey: pulumi.decodeOptionalInput(
        map['objectKey'],
        pulumi.decodeString,
      ),
    );
  }
}
