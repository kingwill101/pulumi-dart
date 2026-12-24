// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_route_map_args_doc}
/// Arguments for getRouteMap.
/// {@endtemplate}
/// {@macro pulumi_network_get_route_map_args_doc}
class const GetRouteMapArgs({
  /// The resource group name of the RouteMap's resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the RouteMap.
  required final pulumi.Input<String> routeMapName,

  /// The name of the VirtualHub containing the RouteMap.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'routeMapName': routeMapName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeMapName: pulumi.decodeInput(
        map['routeMapName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
