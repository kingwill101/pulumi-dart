// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_map_rule.dart';

/// {@template pulumi_network_route_map_args_doc}
/// The set of arguments for RouteMap.
/// {@endtemplate}
/// {@macro pulumi_network_route_map_args_doc}
class const RouteMapArgs({
  /// List of connections which have this RoutMap associated for inbound traffic.
  final pulumi.Input<List<String>?>? associatedInboundConnections,

  /// List of connections which have this RoutMap associated for outbound traffic.
  final pulumi.Input<List<String>?>? associatedOutboundConnections,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The resource group name of the RouteMap's resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the RouteMap.
  final pulumi.Input<String?>? routeMapName,

  /// List of RouteMap rules to be applied.
  final pulumi.Input<List<RouteMapRule>?>? rules,

  /// The name of the VirtualHub containing the RouteMap.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedInboundConnections': ?associatedInboundConnections,
      'associatedOutboundConnections': ?associatedOutboundConnections,
      'id': ?id,
      'resourceGroupName': resourceGroupName,
      'routeMapName': ?routeMapName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteMapRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<RouteMapRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedInboundConnections: pulumi.decodeOptionalInput(
        map['associatedInboundConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      associatedOutboundConnections: pulumi.decodeOptionalInput(
        map['associatedOutboundConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeMapName: pulumi.decodeOptionalInput(
        map['routeMapName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RouteMapRule.fromMap),
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
