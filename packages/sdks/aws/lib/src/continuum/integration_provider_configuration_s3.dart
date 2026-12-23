// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class IntegrationProviderConfigurationS3 {
  /// Name of the bucket that holds the code.
  final pulumi.Input<String> bucket;
  /// External ID that Continuum presents when assuming the role.
  final pulumi.Input<String> externalId;
  /// ARN of the IAM role that Continuum assumes to read the bucket.
  final pulumi.Input<String> roleArn;

  /// Creates a new [IntegrationProviderConfigurationS3].
  /// [bucket] Name of the bucket that holds the code.
  /// [externalId] External ID that Continuum presents when assuming the role.
  /// [roleArn] ARN of the IAM role that Continuum assumes to read the bucket.
  const IntegrationProviderConfigurationS3({
    required this.bucket,
    required this.externalId,
    required this.roleArn,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'externalId': externalId,
      'roleArn': roleArn,
    };
  }

  factory IntegrationProviderConfigurationS3.fromMap(Map<String, dynamic> map) {
    return IntegrationProviderConfigurationS3(
      bucket: pulumi.Input.fromValue(map['bucket'] as String),
      externalId: pulumi.Input.fromValue(map['externalId'] as String),
      roleArn: pulumi.Input.fromValue(map['roleArn'] as String),
    );
  }
}
