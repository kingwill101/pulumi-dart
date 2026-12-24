// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_network_route_args_doc}
class const RouteArgs({
  /// The destination CIDR to which the route applies.
  final pulumi.Input<String?>? addressPrefix,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The IP address packets should be forwarded to. Next hop values are only allowed in routes where the next hop type is VirtualAppliance.
  final pulumi.Input<String?>? nextHopIpAddress,

  /// The type of Azure hop the packet should be sent to.
  required final pulumi.Input<dynamic> nextHopType,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the route.
  final pulumi.Input<String?>? routeName,

  /// The name of the route table.
  required final pulumi.Input<String> routeTableName,

  /// The type of the resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'id': ?id,
      'name': ?name,
      'nextHopIpAddress': ?nextHopIpAddress,
      'nextHopType': nextHopType,
      'resourceGroupName': resourceGroupName,
      'routeName': ?routeName,
      'routeTableName': routeTableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHopIpAddress: pulumi.decodeOptionalInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
      nextHopType: pulumi.decodeInput(map['nextHopType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
      routeTableName: pulumi.decodeInput(
        map['routeTableName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
