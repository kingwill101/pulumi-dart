// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceOverride({
  /// Action that changes the rule group from `DROP` to `ALERT`. This only applies to managed rule groups.
  final pulumi.Input<String?>? action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
    );
  }
}
