// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_security_group_rule_access.dart';

/// A network security group rule to apply to an inbound endpoint.
class const NetworkSecurityGroupRule({
  /// The action that should be taken for a specified IP address, subnet range or tag.
  required final pulumi.Input<NetworkSecurityGroupRuleAccess> access,

  /// Priorities within a pool must be unique and are evaluated in order of priority. The lower the number the higher the priority. For example, rules could be specified with order numbers of 150, 250, and 350. The rule with the order number of 150 takes precedence over the rule that has an order of 250. Allowed priorities are 150 to 4096. If any reserved or duplicate values are provided the request fails with HTTP status code 400.
  required final pulumi.Input<int> priority,

  /// Valid values are a single IP address (i.e. 10.10.10.10), IP subnet (i.e. 192.168.1.0/24), default tag, or * (for all addresses).  If any other values are provided the request fails with HTTP status code 400.
  required final pulumi.Input<String> sourceAddressPrefix,

  /// Valid values are '*' (for all ports 0 - 65535) or arrays of ports or port ranges (i.e. 100-200). The ports should in the range of 0 to 65535 and the port ranges or ports can't overlap. If any other values are provided the request fails with HTTP status code 400. Default value will be *.
  final pulumi.Input<List<String>?>? sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access':
          pulumi.Input.mapInputValue<NetworkSecurityGroupRuleAccess, String>(
            access,
            (value) => value.wireValue,
          ),
      'priority': priority,
      'sourceAddressPrefix': sourceAddressPrefix,
      'sourcePortRanges': ?sourcePortRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeEnumInput(
        map['access'],
        NetworkSecurityGroupRuleAccess.fromValue,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      sourceAddressPrefix: pulumi.decodeInput(
        map['sourceAddressPrefix'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
