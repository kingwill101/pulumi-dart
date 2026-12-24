// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_security_group_response.dart';

/// Result data returned by getSecurityRule.
class const GetSecurityRuleResult({
  /// The network traffic is allowed or denied.
  final String? access,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description for this rule. Restricted to 140 chars.
  final String? description,

  /// The destination address prefix. CIDR or destination IP range. Asterisk '*' can also be used to match all source IPs. Default tags such as 'VirtualNetwork', 'AzureLoadBalancer' and 'Internet' can also be used.
  final String? destinationAddressPrefix,

  /// The destination address prefixes. CIDR or destination IP ranges.
  final List<String>? destinationAddressPrefixes,

  /// The application security group specified as destination.
  final List<ApplicationSecurityGroupResponse>?
  destinationApplicationSecurityGroups,

  /// The destination port or range. Integer or range between 0 and 65535. Asterisk '*' can also be used to match all ports.
  final String? destinationPortRange,

  /// The destination port ranges.
  final List<String>? destinationPortRanges,

  /// The direction of the rule. The direction specifies if rule will be evaluated on incoming or outgoing traffic.
  final String? direction,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The priority of the rule. The value can be between 100 and 4096. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  final int? priority,

  /// Network protocol this rule applies to.
  final String? protocol,

  /// The provisioning state of the security rule resource.
  final String? provisioningState,

  /// The CIDR or source IP range. Asterisk '*' can also be used to match all source IPs. Default tags such as 'VirtualNetwork', 'AzureLoadBalancer' and 'Internet' can also be used. If this is an ingress rule, specifies where network traffic originates from.
  final String? sourceAddressPrefix,

  /// The CIDR or source IP ranges.
  final List<String>? sourceAddressPrefixes,

  /// The application security group specified as source.
  final List<ApplicationSecurityGroupResponse>? sourceApplicationSecurityGroups,

  /// The source port or range. Integer or range between 0 and 65535. Asterisk '*' can also be used to match all ports.
  final String? sourcePortRange,

  /// The source port ranges.
  final List<String>? sourcePortRanges,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': ?access,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'destinationAddressPrefix': ?destinationAddressPrefix,
      'destinationAddressPrefixes': ?destinationAddressPrefixes,
      'destinationApplicationSecurityGroups':
          ?switch (destinationApplicationSecurityGroups) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ApplicationSecurityGroupResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'destinationPortRange': ?destinationPortRange,
      'destinationPortRanges': ?destinationPortRanges,
      'direction': ?direction,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'protocol': ?protocol,
      'provisioningState': ?provisioningState,
      'sourceAddressPrefix': ?sourceAddressPrefix,
      'sourceAddressPrefixes': ?sourceAddressPrefixes,
      'sourceApplicationSecurityGroups':
          ?switch (sourceApplicationSecurityGroups) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ApplicationSecurityGroupResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'sourcePortRange': ?sourcePortRange,
      'sourcePortRanges': ?sourcePortRanges,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptional(map['access'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddressPrefix: pulumi.decodeOptional(
        map['destinationAddressPrefix'],
        pulumi.decodeString,
      ),
      destinationAddressPrefixes: pulumi.decodeOptional(
        map['destinationAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationApplicationSecurityGroups: pulumi.decodeOptional(
        map['destinationApplicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      destinationPortRange: pulumi.decodeOptional(
        map['destinationPortRange'],
        pulumi.decodeString,
      ),
      destinationPortRanges: pulumi.decodeOptional(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceAddressPrefix: pulumi.decodeOptional(
        map['sourceAddressPrefix'],
        pulumi.decodeString,
      ),
      sourceAddressPrefixes: pulumi.decodeOptional(
        map['sourceAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceApplicationSecurityGroups: pulumi.decodeOptional(
        map['sourceApplicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      sourcePortRange: pulumi.decodeOptional(
        map['sourcePortRange'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeOptional(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
