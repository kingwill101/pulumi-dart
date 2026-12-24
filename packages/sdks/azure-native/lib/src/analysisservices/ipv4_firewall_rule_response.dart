// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detail of firewall rule.
class const IPv4FirewallRuleResponse({
  /// The rule name.
  final pulumi.Input<String?>? firewallRuleName,

  /// The end range of IPv4.
  final pulumi.Input<String?>? rangeEnd,

  /// The start range of IPv4.
  final pulumi.Input<String?>? rangeStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleName': ?firewallRuleName,
      'rangeEnd': ?rangeEnd,
      'rangeStart': ?rangeStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleName: pulumi.decodeOptionalInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      rangeEnd: pulumi.decodeOptionalInput(
        map['rangeEnd'],
        pulumi.decodeString,
      ),
      rangeStart: pulumi.decodeOptionalInput(
        map['rangeStart'],
        pulumi.decodeString,
      ),
    );
  }
}
