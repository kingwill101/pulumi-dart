// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryNetworkRuleSetIpRule({
  /// The behaviour for requests matching this rule. At this time the only supported value is `Allow`
  required final pulumi.Input<String> action,

  /// The CIDR block from which requests will match the rule.
  required final pulumi.Input<String> ipRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'ipRange': ipRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
    );
  }
}
