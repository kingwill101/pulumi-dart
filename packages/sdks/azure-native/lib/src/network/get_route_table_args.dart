// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_route_table_args_doc}
/// Arguments for getRouteTable.
/// {@endtemplate}
/// {@macro pulumi_network_get_route_table_args_doc}
class const GetRouteTableArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the route table.
  required final pulumi.Input<String> routeTableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'routeTableName': routeTableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTableName: pulumi.decodeInput(
        map['routeTableName'],
        pulumi.decodeString,
      ),
    );
  }
}
