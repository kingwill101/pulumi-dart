// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AdminAccountAdminScopeFirewallTypeScope({
  /// Whether to allow the administrator to manage all firewall types.
  final pulumi.Input<bool?>? allFirewallTypesEnabled,

  /// Set of firewall types that the administrator can manage. Valid values: `WAF`, `SHIELD_ADVANCED`.
  final pulumi.Input<List<String>?>? firewallTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allFirewallTypesEnabled': ?allFirewallTypesEnabled,
      'firewallTypes': ?firewallTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allFirewallTypesEnabled: pulumi.decodeOptionalInput(
        map['allFirewallTypesEnabled'],
        pulumi.decodeBool,
      ),
      firewallTypes: pulumi.decodeOptionalInput(
        map['firewallTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
