// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkSecurityGroupSecurityRule({
  /// Is network traffic is allowed or denied?
  required final pulumi.Input<String> access,

  /// The description for this rule.
  required final pulumi.Input<String> description,

  /// CIDR or destination IP range or * to match any IP.
  required final pulumi.Input<String> destinationAddressPrefix,

  /// A list of CIDRs or destination IP ranges.
  required final pulumi.Input<List<String>> destinationAddressPrefixes,

  /// A List of destination Application Security Group IDs
  final pulumi.Input<List<String>?>? destinationApplicationSecurityGroupIds,

  /// The Destination Port or Range.
  required final pulumi.Input<String> destinationPortRange,
  required final pulumi.Input<List<String>> destinationPortRanges,

  /// The direction specifies if rule will be evaluated on incoming or outgoing traffic.
  required final pulumi.Input<String> direction,

  /// Specifies the Name of the Network Security Group.
  required final pulumi.Input<String> name,

  /// The priority of the rule
  required final pulumi.Input<int> priority,

  /// The network protocol this rule applies to.
  required final pulumi.Input<String> protocol,

  /// CIDR or source IP range or * to match any IP.
  required final pulumi.Input<String> sourceAddressPrefix,

  /// A list of CIDRs or source IP ranges.
  required final pulumi.Input<List<String>> sourceAddressPrefixes,

  /// A List of source Application Security Group IDs
  final pulumi.Input<List<String>?>? sourceApplicationSecurityGroupIds,

  /// The Source Port or Range.
  required final pulumi.Input<String> sourcePortRange,
  required final pulumi.Input<List<String>> sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'description': description,
      'destinationAddressPrefix': destinationAddressPrefix,
      'destinationAddressPrefixes': destinationAddressPrefixes,
      'destinationApplicationSecurityGroupIds':
          ?destinationApplicationSecurityGroupIds,
      'destinationPortRange': destinationPortRange,
      'destinationPortRanges': destinationPortRanges,
      'direction': direction,
      'name': name,
      'priority': priority,
      'protocol': protocol,
      'sourceAddressPrefix': sourceAddressPrefix,
      'sourceAddressPrefixes': sourceAddressPrefixes,
      'sourceApplicationSecurityGroupIds': ?sourceApplicationSecurityGroupIds,
      'sourcePortRange': sourcePortRange,
      'sourcePortRanges': sourcePortRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      destinationAddressPrefix: pulumi.decodeInput(
        map['destinationAddressPrefix'],
        pulumi.decodeString,
      ),
      destinationAddressPrefixes: pulumi.decodeInput(
        map['destinationAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationApplicationSecurityGroupIds: pulumi.decodeOptionalInput(
        map['destinationApplicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPortRange: pulumi.decodeInput(
        map['destinationPortRange'],
        pulumi.decodeString,
      ),
      destinationPortRanges: pulumi.decodeInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceAddressPrefix: pulumi.decodeInput(
        map['sourceAddressPrefix'],
        pulumi.decodeString,
      ),
      sourceAddressPrefixes: pulumi.decodeInput(
        map['sourceAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceApplicationSecurityGroupIds: pulumi.decodeOptionalInput(
        map['sourceApplicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePortRange: pulumi.decodeInput(
        map['sourcePortRange'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
