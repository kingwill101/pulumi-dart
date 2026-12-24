// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkSecurityGroupSecurityRule({
  /// Specifies whether network traffic is allowed or denied. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> access,

  /// A description for this rule. Restricted to 140 characters.
  final pulumi.Input<String?>? description,

  /// CIDR or destination IP range or * to match any IP. Tags such as `VirtualNetwork`, `AzureLoadBalancer` and `Internet` can also be used. This is required if `destinationAddressPrefixes` is not specified.
  final pulumi.Input<String?>? destinationAddressPrefix,

  /// List of destination address prefixes. Tags may not be used. This is required if `destinationAddressPrefix` is not specified.
  final pulumi.Input<List<String>?>? destinationAddressPrefixes,

  /// A List of destination Application Security Group IDs
  final pulumi.Input<List<String>?>? destinationApplicationSecurityGroupIds,

  /// Destination Port or Range. Integer or range between `0` and `65535` or `*` to match any. This is required if `destinationPortRanges` is not specified.
  final pulumi.Input<String?>? destinationPortRange,

  /// List of destination ports or port ranges. This is required if `destinationPortRange` is not specified.
  final pulumi.Input<List<String>?>? destinationPortRanges,

  /// The direction specifies if rule will be evaluated on incoming or outgoing traffic. Possible values are `Inbound` and `Outbound`.
  required final pulumi.Input<String> direction,

  /// The name of the security rule.
  required final pulumi.Input<String> name,

  /// Specifies the priority of the rule. The value can be between 100 and 4096. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  required final pulumi.Input<int> priority,

  /// Network protocol this rule applies to. Possible values include `Tcp`, `Udp`, `Icmp`, `Esp`, `Ah` or `*` (which matches all).
  required final pulumi.Input<String> protocol,

  /// CIDR or source IP range or * to match any IP. Tags such as `VirtualNetwork`, `AzureLoadBalancer` and `Internet` can also be used. This is required if `sourceAddressPrefixes` is not specified.
  final pulumi.Input<String?>? sourceAddressPrefix,

  /// List of source address prefixes. Tags may not be used. This is required if `sourceAddressPrefix` is not specified.
  final pulumi.Input<List<String>?>? sourceAddressPrefixes,

  /// A List of source Application Security Group IDs
  final pulumi.Input<List<String>?>? sourceApplicationSecurityGroupIds,

  /// Source Port or Range. Integer or range between `0` and `65535` or `*` to match any. This is required if `sourcePortRanges` is not specified.
  final pulumi.Input<String?>? sourcePortRange,

  /// List of source ports or port ranges. This is required if `sourcePortRange` is not specified.
  final pulumi.Input<List<String>?>? sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'description': ?description,
      'destinationAddressPrefix': ?destinationAddressPrefix,
      'destinationAddressPrefixes': ?destinationAddressPrefixes,
      'destinationApplicationSecurityGroupIds':
          ?destinationApplicationSecurityGroupIds,
      'destinationPortRange': ?destinationPortRange,
      'destinationPortRanges': ?destinationPortRanges,
      'direction': direction,
      'name': name,
      'priority': priority,
      'protocol': protocol,
      'sourceAddressPrefix': ?sourceAddressPrefix,
      'sourceAddressPrefixes': ?sourceAddressPrefixes,
      'sourceApplicationSecurityGroupIds': ?sourceApplicationSecurityGroupIds,
      'sourcePortRange': ?sourcePortRange,
      'sourcePortRanges': ?sourcePortRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddressPrefix: pulumi.decodeOptionalInput(
        map['destinationAddressPrefix'],
        pulumi.decodeString,
      ),
      destinationAddressPrefixes: pulumi.decodeOptionalInput(
        map['destinationAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationApplicationSecurityGroupIds: pulumi.decodeOptionalInput(
        map['destinationApplicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPortRange: pulumi.decodeOptionalInput(
        map['destinationPortRange'],
        pulumi.decodeString,
      ),
      destinationPortRanges: pulumi.decodeOptionalInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceAddressPrefix: pulumi.decodeOptionalInput(
        map['sourceAddressPrefix'],
        pulumi.decodeString,
      ),
      sourceAddressPrefixes: pulumi.decodeOptionalInput(
        map['sourceAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceApplicationSecurityGroupIds: pulumi.decodeOptionalInput(
        map['sourceApplicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePortRange: pulumi.decodeOptionalInput(
        map['sourcePortRange'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
