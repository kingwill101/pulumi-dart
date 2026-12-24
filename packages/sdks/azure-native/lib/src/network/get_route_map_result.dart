// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_map_rule_response.dart';

/// Result data returned by getRouteMap.
class const GetRouteMapResult({
  /// List of connections which have this RoutMap associated for inbound traffic.
  final List<String>? associatedInboundConnections,

  /// List of connections which have this RoutMap associated for outbound traffic.
  final List<String>? associatedOutboundConnections,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the RouteMap resource.
  final String? provisioningState,

  /// List of RouteMap rules to be applied.
  final List<RouteMapRuleResponse>? rules,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedInboundConnections': ?associatedInboundConnections,
      'associatedOutboundConnections': ?associatedOutboundConnections,
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RouteMapRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedInboundConnections: pulumi.decodeOptional(
        map['associatedInboundConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      associatedOutboundConnections: pulumi.decodeOptional(
        map['associatedOutboundConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RouteMapRuleResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
