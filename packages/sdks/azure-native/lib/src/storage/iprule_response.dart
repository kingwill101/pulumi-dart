// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP rule with specific IP or IP range in CIDR format.
class IPRuleResponse {
  /// The action of IP ACL rule.
  final pulumi.Input<String?>? action;

  /// Specifies the IP or IP range in CIDR format. Only IPV4 address is allowed.
  final pulumi.Input<String> iPAddressOrRange;

  /// Creates a new [IPRuleResponse].
  /// [action] The action of IP ACL rule.
  /// [iPAddressOrRange] Specifies the IP or IP range in CIDR format. Only IPV4 address is allowed.
  new({pulumi.Input<String?>? action, required this.iPAddressOrRange})
    : action = action ?? pulumi.Input.fromValue('Allow');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'iPAddressOrRange': iPAddressOrRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      iPAddressOrRange: pulumi.decodeInput(
        map['iPAddressOrRange'],
        pulumi.decodeString,
      ),
    );
  }
}
