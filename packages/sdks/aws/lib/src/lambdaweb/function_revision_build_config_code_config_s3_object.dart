// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionRevisionBuildConfigCodeConfigS3Object({
  /// Name of the Amazon S3 bucket.
  required final pulumi.Input<String> bucket,

  /// Amazon S3 object key.
  required final pulumi.Input<String> key,

  /// Version ID of the Amazon S3 object.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'key': key,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
