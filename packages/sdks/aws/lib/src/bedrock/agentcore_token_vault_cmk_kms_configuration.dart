// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreTokenVaultCmkKmsConfiguration({
  /// Type of KMS key. Valid values: `CustomerManagedKey`, `ServiceManagedKey`.
  required final pulumi.Input<String> keyType,

  /// ARN of the KMS key.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyType': keyType, 'kmsKeyArn': ?kmsKeyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
