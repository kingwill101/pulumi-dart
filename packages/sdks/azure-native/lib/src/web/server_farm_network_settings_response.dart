// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network settings for an app service plan.
class const ServerFarmNetworkSettingsResponse({
  /// Azure Resource Manager ID of the Virtual network and subnet to be joined by Regional VNET Integration. This must be of the form /subscriptions/{subscriptionName}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/virtualNetworks/{vnetName}/subnets/{subnetName}
  final pulumi.Input<String?>? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'virtualNetworkSubnetId': ?virtualNetworkSubnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNetworkSubnetId: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
