// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleProtocol({
  /// Port number of the protocol. Range is 0-64000.
  required final pulumi.Input<int> port,

  /// Protocol type. Possible values are `Http` and `Https`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
