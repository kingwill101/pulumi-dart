// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualNetworkRule.
class const GetVirtualNetworkRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Create firewall rule before the virtual network has vnet service endpoint enabled.
  final bool? ignoreMissingVnetServiceEndpoint,

  /// Resource name.
  final String? name,

  /// Virtual Network Rule State
  final String? state,

  /// Resource type.
  final String? type,

  /// The ARM resource id of the virtual network subnet.
  final String? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'ignoreMissingVnetServiceEndpoint': ?ignoreMissingVnetServiceEndpoint,
      'name': ?name,
      'state': ?state,
      'type': ?type,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreMissingVnetServiceEndpoint: pulumi.decodeOptional(
        map['ignoreMissingVnetServiceEndpoint'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkSubnetId: pulumi.decodeOptional(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
