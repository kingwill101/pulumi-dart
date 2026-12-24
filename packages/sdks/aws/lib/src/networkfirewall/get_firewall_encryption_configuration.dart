// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallEncryptionConfiguration({
  /// ID of the KMS customer managed key.
  required final pulumi.Input<String> keyId,

  /// Type of the KMS key used by the firewall.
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
