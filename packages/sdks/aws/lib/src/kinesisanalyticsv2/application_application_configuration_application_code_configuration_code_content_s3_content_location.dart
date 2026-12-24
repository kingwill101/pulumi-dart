// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContentS3ContentLocation({
  /// ARN for the S3 bucket containing the application code.
  required final pulumi.Input<String> bucketArn,

  /// File key for the object containing the application code.
  required final pulumi.Input<String> fileKey,

  /// Version of the object containing the application code.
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
