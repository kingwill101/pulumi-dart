// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_link.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_network_express_route_port_args_doc}
/// The set of arguments for ExpressRoutePort.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_port_args_doc}
class const ExpressRoutePortArgs({
  /// Bandwidth of procured ports in Gbps.
  final pulumi.Input<int?>? bandwidthInGbps,

  /// The billing type of the ExpressRoutePort resource.
  final pulumi.Input<dynamic>? billingType,

  /// Encapsulation method on physical ports.
  final pulumi.Input<dynamic>? encapsulation,

  /// The name of the ExpressRoutePort resource.
  final pulumi.Input<String?>? expressRoutePortName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The identity of ExpressRoutePort, if configured.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The set of physical links of the ExpressRoutePort resource.
  final pulumi.Input<List<ExpressRouteLink>?>? links,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the peering location that the ExpressRoutePort is mapped to physically.
  final pulumi.Input<String?>? peeringLocation,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInGbps': ?bandwidthInGbps,
      'billingType': ?billingType,
      'encapsulation': ?encapsulation,
      'expressRoutePortName': ?expressRoutePortName,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteLink>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<ExpressRouteLink, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'peeringLocation': ?peeringLocation,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthInGbps: pulumi.decodeOptionalInput(
        map['bandwidthInGbps'],
        pulumi.decodeInt,
      ),
      billingType: pulumi.decodeOptionalInput(
        map['billingType'],
        (value) => value,
      ),
      encapsulation: pulumi.decodeOptionalInput(
        map['encapsulation'],
        (value) => value,
      ),
      expressRoutePortName: pulumi.decodeOptionalInput(
        map['expressRoutePortName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, ExpressRouteLink.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      peeringLocation: pulumi.decodeOptionalInput(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
