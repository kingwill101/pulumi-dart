// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceLoggingConfigurationAccessLogsS3({
  /// Name of S3 bucket.
  final pulumi.Input<String?>? bucketName,

  /// ID of the AWS account that owns the Amazon S3 bucket.
  final pulumi.Input<String?>? bucketOwner,

  /// Whether logging is enabled.
  required final pulumi.Input<bool> enabled,

  /// Bucket prefix.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'bucketOwner': ?bucketOwner,
      'enabled': enabled,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      bucketOwner: pulumi.decodeOptionalInput(
        map['bucketOwner'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
