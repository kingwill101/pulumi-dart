// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TlsInspectionConfigurationEncryptionConfiguration({
  /// ARN of the Amazon Web Services KMS customer managed key.
  required final pulumi.Input<String> keyId,

  /// Type of KMS key to use for encryption of your Network Firewall resources. Valid values: `AWS_OWNED_KMS_KEY`, `CUSTOMER_KMS`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': keyId, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
