// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_security_group_response.dart';

/// Network security rule.
class const SecurityRuleResponse({
  /// The network traffic is allowed or denied.
  required final pulumi.Input<String> access,

  /// A description for this rule. Restricted to 140 chars.
  final pulumi.Input<String?>? description,

  /// The destination address prefix. CIDR or destination IP range. Asterisk '*' can also be used to match all source IPs. Default tags such as 'VirtualNetwork', 'AzureLoadBalancer' and 'Internet' can also be used.
  final pulumi.Input<String?>? destinationAddressPrefix,

  /// The destination address prefixes. CIDR or destination IP ranges.
  final pulumi.Input<List<String>?>? destinationAddressPrefixes,

  /// The application security group specified as destination.
  final pulumi.Input<List<ApplicationSecurityGroupResponse>?>?
  destinationApplicationSecurityGroups,

  /// The destination port or range. Integer or range between 0 and 65535. Asterisk '*' can also be used to match all ports.
  final pulumi.Input<String?>? destinationPortRange,

  /// The destination port ranges.
  final pulumi.Input<List<String>?>? destinationPortRanges,

  /// The direction of the rule. The direction specifies if rule will be evaluated on incoming or outgoing traffic.
  required final pulumi.Input<String> direction,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The priority of the rule. The value can be between 100 and 4096. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  required final pulumi.Input<int> priority,

  /// Network protocol this rule applies to.
  required final pulumi.Input<String> protocol,

  /// The provisioning state of the security rule resource.
  required final pulumi.Input<String> provisioningState,

  /// The CIDR or source IP range. Asterisk '*' can also be used to match all source IPs. Default tags such as 'VirtualNetwork', 'AzureLoadBalancer' and 'Internet' can also be used. If this is an ingress rule, specifies where network traffic originates from.
  final pulumi.Input<String?>? sourceAddressPrefix,

  /// The CIDR or source IP ranges.
  final pulumi.Input<List<String>?>? sourceAddressPrefixes,

  /// The application security group specified as source.
  final pulumi.Input<List<ApplicationSecurityGroupResponse>?>?
  sourceApplicationSecurityGroups,

  /// The source port or range. Integer or range between 0 and 65535. Asterisk '*' can also be used to match all ports.
  final pulumi.Input<String?>? sourcePortRange,

  /// The source port ranges.
  final pulumi.Input<List<String>?>? sourcePortRanges,

  /// The type of the resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'description': ?description,
      'destinationAddressPrefix': ?destinationAddressPrefix,
      'destinationAddressPrefixes': ?destinationAddressPrefixes,
      'destinationApplicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationSecurityGroupResponse>,
            List<Map<String, dynamic>>
          >(
            destinationApplicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationSecurityGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationPortRange': ?destinationPortRange,
      'destinationPortRanges': ?destinationPortRanges,
      'direction': direction,
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'priority': priority,
      'protocol': protocol,
      'provisioningState': provisioningState,
      'sourceAddressPrefix': ?sourceAddressPrefix,
      'sourceAddressPrefixes': ?sourceAddressPrefixes,
      'sourceApplicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationSecurityGroupResponse>,
            List<Map<String, dynamic>>
          >(
            sourceApplicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationSecurityGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePortRange': ?sourcePortRange,
      'sourcePortRanges': ?sourcePortRanges,
      'type': ?type,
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
      destinationApplicationSecurityGroups: pulumi.decodeOptionalInput(
        map['destinationApplicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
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
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceAddressPrefix: pulumi.decodeOptionalInput(
        map['sourceAddressPrefix'],
        pulumi.decodeString,
      ),
      sourceAddressPrefixes: pulumi.decodeOptionalInput(
        map['sourceAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceApplicationSecurityGroups: pulumi.decodeOptionalInput(
        map['sourceApplicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      sourcePortRange: pulumi.decodeOptionalInput(
        map['sourcePortRange'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
