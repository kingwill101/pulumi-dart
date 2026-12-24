// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Route resources.
class const RouteState({
  /// The destination to which the route applies. Can be CIDR (such as `10.1.0.0/16`) or [Azure Service Tag](https://docs.microsoft.com/azure/virtual-network/service-tags-overview) (such as `ApiManagement`, `AzureBackup` or `AzureMonitor`) format.
  final pulumi.Input<String?>? addressPrefix,

  /// The name of the route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Contains the IP address packets should be forwarded to. Next hop values are only allowed in routes where the next hop type is `VirtualAppliance`.
  final pulumi.Input<String?>? nextHopInIpAddress,

  /// The type of Azure hop the packet should be sent to. Possible values are `VirtualNetworkGateway`, `VnetLocal`, `Internet`, `VirtualAppliance` and `None`.
  final pulumi.Input<String?>? nextHopType,

  /// The name of the resource group in which to create the route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The name of the route table within which create the route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? routeTableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'name': ?name,
      'nextHopInIpAddress': ?nextHopInIpAddress,
      'nextHopType': ?nextHopType,
      'resourceGroupName': ?resourceGroupName,
      'routeTableName': ?routeTableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHopInIpAddress: pulumi.decodeOptionalInput(
        map['nextHopInIpAddress'],
        pulumi.decodeString,
      ),
      nextHopType: pulumi.decodeOptionalInput(
        map['nextHopType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTableName: pulumi.decodeOptionalInput(
        map['routeTableName'],
        pulumi.decodeString,
      ),
    );
  }
}
