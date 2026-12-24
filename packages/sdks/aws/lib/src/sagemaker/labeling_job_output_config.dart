// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobOutputConfig({
  /// ID of the key used to encrypt the output data.
  final pulumi.Input<String?>? kmsKeyId,

  /// S3 location to write output data.
  required final pulumi.Input<String> s3OutputPath,

  /// SNS output topic ARN.
  final pulumi.Input<String?>? snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      's3OutputPath': s3OutputPath,
      'snsTopicArn': ?snsTopicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      s3OutputPath: pulumi.decodeInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
