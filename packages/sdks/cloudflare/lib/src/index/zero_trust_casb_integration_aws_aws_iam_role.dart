// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbIntegrationAwsAwsIamRole({
  /// External ID required when assuming the IAM role.
  required final pulumi.Input<String> externalId,

  /// ARN of the cross-account IAM role Cloudflare will assume.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalId': externalId, 'roleArn': roleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalId: pulumi.decodeInput(map['externalId'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
