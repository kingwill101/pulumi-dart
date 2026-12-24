// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_authorization_response.dart';
import 'express_route_circuit_peering_response.dart';
import 'express_route_circuit_service_provider_properties_response.dart';
import 'express_route_circuit_sku_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getExpressRouteCircuit.
class const GetExpressRouteCircuitResult({
  /// Allow classic operations.
  final bool? allowClassicOperations,

  /// The authorizationKey.
  final String? authorizationKey,

  /// The authorization status of the Circuit.
  final String? authorizationStatus,

  /// The list of authorizations.
  final List<ExpressRouteCircuitAuthorizationResponse>? authorizations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The bandwidth of the circuit when the circuit is provisioned on an ExpressRoutePort resource.
  final double? bandwidthInGbps,

  /// The CircuitProvisioningState state of the resource.
  final String? circuitProvisioningState,

  /// Flag denoting rate-limiting status of the ExpressRoute direct-port circuit.
  final bool? enableDirectPortRateLimit,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The reference to the ExpressRoutePort resource when the circuit is provisioned on an ExpressRoutePort resource.
  final SubResourceResponse? expressRoutePort,

  /// The GatewayManager Etag.
  final String? gatewayManagerEtag,

  /// Flag denoting global reach status.
  final bool? globalReachEnabled,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The list of peerings.
  final List<ExpressRouteCircuitPeeringResponse>? peerings,

  /// The provisioning state of the express route circuit resource.
  final String? provisioningState,

  /// The ServiceKey.
  final String? serviceKey,

  /// The ServiceProviderNotes.
  final String? serviceProviderNotes,

  /// The ServiceProviderProperties.
  final ExpressRouteCircuitServiceProviderPropertiesResponse?
  serviceProviderProperties,

  /// The ServiceProviderProvisioningState state of the resource.
  final String? serviceProviderProvisioningState,

  /// The SKU.
  final ExpressRouteCircuitSkuResponse? sku,

  /// The identifier of the circuit traffic. Outer tag for QinQ encapsulation.
  final int? stag,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClassicOperations': ?allowClassicOperations,
      'authorizationKey': ?authorizationKey,
      'authorizationStatus': ?authorizationStatus,
      'authorizations': ?switch (authorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExpressRouteCircuitAuthorizationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'bandwidthInGbps': ?bandwidthInGbps,
      'circuitProvisioningState': ?circuitProvisioningState,
      'enableDirectPortRateLimit': ?enableDirectPortRateLimit,
      'etag': ?etag,
      'expressRoutePort': ?expressRoutePort?.toMap(),
      'gatewayManagerEtag': ?gatewayManagerEtag,
      'globalReachEnabled': ?globalReachEnabled,
      'id': ?id,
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
      'serviceKey': ?serviceKey,
      'serviceProviderNotes': ?serviceProviderNotes,
      'serviceProviderProperties': ?serviceProviderProperties?.toMap(),
      'serviceProviderProvisioningState': ?serviceProviderProvisioningState,
      'sku': ?sku?.toMap(),
      'stag': ?stag,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowClassicOperations: pulumi.decodeOptional(
        map['allowClassicOperations'],
        pulumi.decodeBool,
      ),
      authorizationKey: pulumi.decodeOptional(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      authorizationStatus: pulumi.decodeOptional(
        map['authorizationStatus'],
        pulumi.decodeString,
      ),
      authorizations: pulumi.decodeOptional(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitAuthorizationResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bandwidthInGbps: pulumi.decodeOptional(
        map['bandwidthInGbps'],
        pulumi.decodeNumber,
      ),
      circuitProvisioningState: pulumi.decodeOptional(
        map['circuitProvisioningState'],
        pulumi.decodeString,
      ),
      enableDirectPortRateLimit: pulumi.decodeOptional(
        map['enableDirectPortRateLimit'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRoutePort: pulumi.decodeNullableObject(
        map['expressRoutePort'],
        SubResourceResponse.fromMap,
      ),
      gatewayManagerEtag: pulumi.decodeOptional(
        map['gatewayManagerEtag'],
        pulumi.decodeString,
      ),
      globalReachEnabled: pulumi.decodeOptional(
        map['globalReachEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      serviceKey: pulumi.decodeOptional(map['serviceKey'], pulumi.decodeString),
      serviceProviderNotes: pulumi.decodeOptional(
        map['serviceProviderNotes'],
        pulumi.decodeString,
      ),
      serviceProviderProperties: pulumi.decodeNullableObject(
        map['serviceProviderProperties'],
        ExpressRouteCircuitServiceProviderPropertiesResponse.fromMap,
      ),
      serviceProviderProvisioningState: pulumi.decodeOptional(
        map['serviceProviderProvisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ExpressRouteCircuitSkuResponse.fromMap,
      ),
      stag: pulumi.decodeOptional(map['stag'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
