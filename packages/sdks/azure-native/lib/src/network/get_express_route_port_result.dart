// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_link_response.dart';
import 'managed_service_identity_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getExpressRoutePort.
class const GetExpressRoutePortResult({
  /// Date of the physical port allocation to be used in Letter of Authorization.
  final String? allocationDate,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Bandwidth of procured ports in Gbps.
  final int? bandwidthInGbps,

  /// The billing type of the ExpressRoutePort resource.
  final String? billingType,

  /// Reference the ExpressRoute circuit(s) that are provisioned on this ExpressRoutePort resource.
  final List<SubResourceResponse>? circuits,

  /// Encapsulation method on physical ports.
  final String? encapsulation,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Ether type of the physical port.
  final String? etherType,

  /// Resource ID.
  final String? id,

  /// The identity of ExpressRoutePort, if configured.
  final ManagedServiceIdentityResponse? identity,

  /// The set of physical links of the ExpressRoutePort resource.
  final List<ExpressRouteLinkResponse>? links,

  /// Resource location.
  final String? location,

  /// Maximum transmission unit of the physical port pair(s).
  final String? mtu,

  /// Resource name.
  final String? name,

  /// The name of the peering location that the ExpressRoutePort is mapped to physically.
  final String? peeringLocation,

  /// Aggregate Gbps of associated circuit bandwidths.
  final double? provisionedBandwidthInGbps,

  /// The provisioning state of the express route port resource.
  final String? provisioningState,

  /// The resource GUID property of the express route port resource.
  final String? resourceGuid,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationDate': ?allocationDate,
      'azureApiVersion': ?azureApiVersion,
      'bandwidthInGbps': ?bandwidthInGbps,
      'billingType': ?billingType,
      'circuits': ?switch (circuits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'encapsulation': ?encapsulation,
      'etag': ?etag,
      'etherType': ?etherType,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'links': ?switch (links) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExpressRouteLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'mtu': ?mtu,
      'name': ?name,
      'peeringLocation': ?peeringLocation,
      'provisionedBandwidthInGbps': ?provisionedBandwidthInGbps,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationDate: pulumi.decodeOptional(
        map['allocationDate'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bandwidthInGbps: pulumi.decodeOptional(
        map['bandwidthInGbps'],
        pulumi.decodeInt,
      ),
      billingType: pulumi.decodeOptional(
        map['billingType'],
        pulumi.decodeString,
      ),
      circuits: pulumi.decodeOptional(
        map['circuits'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      encapsulation: pulumi.decodeOptional(
        map['encapsulation'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      etherType: pulumi.decodeOptional(map['etherType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      links: pulumi.decodeOptional(
        map['links'],
        (value) =>
            pulumi.decodeObjectList(value, ExpressRouteLinkResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mtu: pulumi.decodeOptional(map['mtu'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringLocation: pulumi.decodeOptional(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      provisionedBandwidthInGbps: pulumi.decodeOptional(
        map['provisionedBandwidthInGbps'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
