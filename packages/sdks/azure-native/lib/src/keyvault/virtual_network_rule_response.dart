// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rule governing the accessibility of a vault from a specific virtual network.
class const VirtualNetworkRuleResponse({
  /// Full resource id of a vnet subnet, such as '/subscriptions/subid/resourceGroups/rg1/providers/Microsoft.Network/virtualNetworks/test-vnet/subnets/subnet1'.
  required final pulumi.Input<String> id,

  /// Property to specify whether NRP will ignore the check if parent subnet has serviceEndpoints configured.
  final pulumi.Input<bool?>? ignoreMissingVnetServiceEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ignoreMissingVnetServiceEndpoint': ?ignoreMissingVnetServiceEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ignoreMissingVnetServiceEndpoint: pulumi.decodeOptionalInput(
        map['ignoreMissingVnetServiceEndpoint'],
        pulumi.decodeBool,
      ),
    );
  }
}
