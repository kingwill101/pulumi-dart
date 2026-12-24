// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_next_hop_response.dart';
import 'routing_rule_route_destination_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoutingRule.
class const GetRoutingRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description for this rule.
  final String? description,

  /// Indicates the destination for this particular rule.
  final RoutingRuleRouteDestinationResponse? destination,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Indicates the next hop for this particular rule.
  final RoutingRuleNextHopResponse? nextHop,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Unique identifier for this resource.
  final String? resourceGuid,

  /// The system metadata related to this resource.
  final SystemDataResponse? systemData,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'destination': ?destination?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'nextHop': ?nextHop?.toMap(),
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        RoutingRuleRouteDestinationResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeNullableObject(
        map['nextHop'],
        RoutingRuleNextHopResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
