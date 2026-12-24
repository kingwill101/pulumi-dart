// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_hub_route_table_args_doc}
/// Arguments for getHubRouteTable.
/// {@endtemplate}
/// {@macro pulumi_network_get_hub_route_table_args_doc}
class const GetHubRouteTableArgs({
  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the RouteTable.
  required final pulumi.Input<String> routeTableName,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'routeTableName': routeTableName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTableName: pulumi.decodeInput(
        map['routeTableName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
