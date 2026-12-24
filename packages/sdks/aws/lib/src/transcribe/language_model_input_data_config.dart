// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LanguageModelInputDataConfig({
  /// IAM role with access to S3 bucket.
  required final pulumi.Input<String> dataAccessRoleArn,

  /// S3 URI where training data is located.
  required final pulumi.Input<String> s3Uri,

  /// S3 URI where tuning data is located.
  final pulumi.Input<String?>? tuningDataS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAccessRoleArn': dataAccessRoleArn,
      's3Uri': s3Uri,
      'tuningDataS3Uri': ?tuningDataS3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAccessRoleArn: pulumi.decodeInput(
        map['dataAccessRoleArn'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      tuningDataS3Uri: pulumi.decodeOptionalInput(
        map['tuningDataS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
