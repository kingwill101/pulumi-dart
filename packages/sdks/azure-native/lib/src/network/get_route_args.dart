// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_route_args_doc}
/// Arguments for getRoute.
/// {@endtemplate}
/// {@macro pulumi_network_get_route_args_doc}
class const GetRouteArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the route.
  required final pulumi.Input<String> routeName,

  /// The name of the route table.
  required final pulumi.Input<String> routeTableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'routeName': routeName,
      'routeTableName': routeTableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeInput(map['routeName'], pulumi.decodeString),
      routeTableName: pulumi.decodeInput(
        map['routeTableName'],
        pulumi.decodeString,
      ),
    );
  }
}
