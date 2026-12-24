// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_response.dart';
import 'route_filter_rule_response.dart';

/// Result data returned by getRouteFilter.
class const GetRouteFilterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// A collection of references to express route circuit ipv6 peerings.
  final List<ExpressRouteCircuitPeeringResponse>? ipv6Peerings,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// A collection of references to express route circuit peerings.
  final List<ExpressRouteCircuitPeeringResponse>? peerings,

  /// The provisioning state of the route filter resource.
  final String? provisioningState,

  /// Collection of RouteFilterRules contained within a route filter.
  final List<RouteFilterRuleResponse>? rules,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'ipv6Peerings': ?switch (ipv6Peerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExpressRouteCircuitPeeringResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'peerings': ?switch (peerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExpressRouteCircuitPeeringResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouteFilterRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6Peerings: pulumi.decodeOptional(
        map['ipv6Peerings'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitPeeringResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerings: pulumi.decodeOptional(
        map['peerings'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitPeeringResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, RouteFilterRuleResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
