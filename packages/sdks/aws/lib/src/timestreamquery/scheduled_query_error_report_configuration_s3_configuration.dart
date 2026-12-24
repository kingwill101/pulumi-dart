// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryErrorReportConfigurationS3Configuration({
  /// Name of the S3 bucket under which error reports will be created.
  required final pulumi.Input<String> bucketName,

  /// Encryption at rest options for the error reports. If no encryption option is specified, Timestream will choose `SSE_S3` as default. Valid values are `SSE_S3`, `SSE_KMS`.
  final pulumi.Input<String?>? encryptionOption,

  /// Prefix for the error report key.
  final pulumi.Input<String?>? objectKeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'encryptionOption': ?encryptionOption,
      'objectKeyPrefix': ?objectKeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      encryptionOption: pulumi.decodeOptionalInput(
        map['encryptionOption'],
        pulumi.decodeString,
      ),
      objectKeyPrefix: pulumi.decodeOptionalInput(
        map['objectKeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
