// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomPluginLocationS3({
  /// ARN of an S3 bucket.
  required final pulumi.Input<String> bucketArn,

  /// File key for an object in an S3 bucket.
  required final pulumi.Input<String> fileKey,

  /// Version of an object in an S3 bucket.
  final pulumi.Input<String?>? objectVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'fileKey': fileKey,
      'objectVersion': ?objectVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      fileKey: pulumi.decodeInput(map['fileKey'], pulumi.decodeString),
      objectVersion: pulumi.decodeOptionalInput(
        map['objectVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
