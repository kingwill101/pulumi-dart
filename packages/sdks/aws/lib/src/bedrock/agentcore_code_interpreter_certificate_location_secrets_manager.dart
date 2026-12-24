// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreCodeInterpreterCertificateLocationSecretsManager({
  /// ARN of the AWS Secrets Manager secret containing the certificate.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretArn': secretArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
