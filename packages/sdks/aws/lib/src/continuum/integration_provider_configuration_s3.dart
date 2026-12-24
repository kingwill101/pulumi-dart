// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationProviderConfigurationS3({
  /// Name of the bucket that holds the code.
  required final pulumi.Input<String> bucket,

  /// External ID that Continuum presents when assuming the role.
  required final pulumi.Input<String> externalId,

  /// ARN of the IAM role that Continuum assumes to read the bucket.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'externalId': externalId,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      externalId: pulumi.decodeInput(map['externalId'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
