// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a Subnet.
class const SubnetResponse({
  /// Indicates wether to enable Ipv6 or not. If not provided, it will take the same configuration as the cluster.
  final pulumi.Input<bool?>? enableIpv6,

  /// Subnet name.
  required final pulumi.Input<String> name,

  /// Full resource id for the network security group.
  final pulumi.Input<String?>? networkSecurityGroupId,

  /// Enable or Disable apply network policies on private end point in the subnet.
  final pulumi.Input<String?>? privateEndpointNetworkPolicies,

  /// Enable or Disable apply network policies on private link service in the subnet.
  final pulumi.Input<String?>? privateLinkServiceNetworkPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIpv6': ?enableIpv6,
      'name': name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'privateEndpointNetworkPolicies': ?privateEndpointNetworkPolicies,
      'privateLinkServiceNetworkPolicies': ?privateLinkServiceNetworkPolicies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableIpv6: pulumi.decodeOptionalInput(
        map['enableIpv6'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptionalInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      privateEndpointNetworkPolicies: pulumi.decodeOptionalInput(
        map['privateEndpointNetworkPolicies'],
        pulumi.decodeString,
      ),
      privateLinkServiceNetworkPolicies: pulumi.decodeOptionalInput(
        map['privateLinkServiceNetworkPolicies'],
        pulumi.decodeString,
      ),
    );
  }
}
