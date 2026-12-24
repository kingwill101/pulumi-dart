// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual Network ACL Rule object
class const VirtualNetworkRuleResponse({
  /// Resource ID of a subnet, for example: /subscriptions/{subscriptionId}/resourceGroups/{groupName}/providers/Microsoft.Network/virtualNetworks/{virtualNetworkName}/subnets/{subnetName}.
  final pulumi.Input<String?>? id,

  /// Create firewall rule before the virtual network has vnet service endpoint enabled.
  final pulumi.Input<bool?>? ignoreMissingVNetServiceEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ignoreMissingVNetServiceEndpoint': ?ignoreMissingVNetServiceEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ignoreMissingVNetServiceEndpoint: pulumi.decodeOptionalInput(
        map['ignoreMissingVNetServiceEndpoint'],
        pulumi.decodeBool,
      ),
    );
  }
}
