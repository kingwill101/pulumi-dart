// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubnet.
class const GetSubnetResult({
  final String? addressPrefix,

  /// The address prefixes for the subnet.
  final List<String>? addressPrefixes,

  /// Is the default outbound access enabled for the subnet.
  final bool? defaultOutboundAccessEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The ID of the Network Security Group associated with the subnet.
  final String? networkSecurityGroupId,

  /// Enable or Disable network policies for the private endpoint on the subnet.
  final String? privateEndpointNetworkPolicies,

  /// Enable or Disable network policies for the private link service on the subnet.
  final bool? privateLinkServiceNetworkPoliciesEnabled,
  final String? resourceGroupName,

  /// The ID of the Route Table associated with this subnet.
  final String? routeTableId,

  /// A list of Service Endpoints within this subnet.
  final List<String>? serviceEndpoints,
  final String? virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'addressPrefixes': ?addressPrefixes,
      'defaultOutboundAccessEnabled': ?defaultOutboundAccessEnabled,
      'id': ?id,
      'name': ?name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'privateEndpointNetworkPolicies': ?privateEndpointNetworkPolicies,
      'privateLinkServiceNetworkPoliciesEnabled':
          ?privateLinkServiceNetworkPoliciesEnabled,
      'resourceGroupName': ?resourceGroupName,
      'routeTableId': ?routeTableId,
      'serviceEndpoints': ?serviceEndpoints,
      'virtualNetworkName': ?virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      addressPrefixes: pulumi.decodeOptional(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultOutboundAccessEnabled: pulumi.decodeOptional(
        map['defaultOutboundAccessEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptional(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      privateEndpointNetworkPolicies: pulumi.decodeOptional(
        map['privateEndpointNetworkPolicies'],
        pulumi.decodeString,
      ),
      privateLinkServiceNetworkPoliciesEnabled: pulumi.decodeOptional(
        map['privateLinkServiceNetworkPoliciesEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTableId: pulumi.decodeOptional(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      serviceEndpoints: pulumi.decodeOptional(
        map['serviceEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkName: pulumi.decodeOptional(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
