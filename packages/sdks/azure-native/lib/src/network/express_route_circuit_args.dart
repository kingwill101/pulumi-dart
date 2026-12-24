// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_authorization.dart';
import 'express_route_circuit_peering.dart';
import 'express_route_circuit_service_provider_properties.dart';
import 'express_route_circuit_sku.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_express_route_circuit_args_doc}
/// The set of arguments for ExpressRouteCircuit.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_circuit_args_doc}
class const ExpressRouteCircuitArgs({
  /// Allow classic operations.
  final pulumi.Input<bool?>? allowClassicOperations,

  /// The authorizationKey.
  final pulumi.Input<String?>? authorizationKey,

  /// The list of authorizations.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<ExpressRouteCircuitAuthorization>?>? authorizations,

  /// The bandwidth of the circuit when the circuit is provisioned on an ExpressRoutePort resource.
  final pulumi.Input<double?>? bandwidthInGbps,

  /// The name of the circuit.
  final pulumi.Input<String?>? circuitName,

  /// The CircuitProvisioningState state of the resource.
  final pulumi.Input<String?>? circuitProvisioningState,

  /// Flag denoting rate-limiting status of the ExpressRoute direct-port circuit.
  final pulumi.Input<bool?>? enableDirectPortRateLimit,

  /// The reference to the ExpressRoutePort resource when the circuit is provisioned on an ExpressRoutePort resource.
  final pulumi.Input<SubResource?>? expressRoutePort,

  /// The GatewayManager Etag.
  final pulumi.Input<String?>? gatewayManagerEtag,

  /// Flag denoting global reach status.
  final pulumi.Input<bool?>? globalReachEnabled,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The list of peerings.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<ExpressRouteCircuitPeering>?>? peerings,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The ServiceKey.
  final pulumi.Input<String?>? serviceKey,

  /// The ServiceProviderNotes.
  final pulumi.Input<String?>? serviceProviderNotes,

  /// The ServiceProviderProperties.
  final pulumi.Input<ExpressRouteCircuitServiceProviderProperties?>?
  serviceProviderProperties,

  /// The ServiceProviderProvisioningState state of the resource.
  final pulumi.Input<dynamic>? serviceProviderProvisioningState,

  /// The SKU.
  final pulumi.Input<ExpressRouteCircuitSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClassicOperations': ?allowClassicOperations,
      'authorizationKey': ?authorizationKey,
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteCircuitAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteCircuitAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bandwidthInGbps': ?bandwidthInGbps,
      'circuitName': ?circuitName,
      'circuitProvisioningState': ?circuitProvisioningState,
      'enableDirectPortRateLimit': ?enableDirectPortRateLimit,
      'expressRoutePort':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(expressRoutePort, (value) => value.toMap()),
      'gatewayManagerEtag': ?gatewayManagerEtag,
      'globalReachEnabled': ?globalReachEnabled,
      'id': ?id,
      'location': ?location,
      'peerings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteCircuitPeering>,
            List<Map<String, dynamic>>
          >(
            peerings,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteCircuitPeering,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'serviceKey': ?serviceKey,
      'serviceProviderNotes': ?serviceProviderNotes,
      'serviceProviderProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitServiceProviderProperties,
            Map<String, dynamic>
          >(serviceProviderProperties, (value) => value.toMap()),
      'serviceProviderProvisioningState': ?serviceProviderProvisioningState,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowClassicOperations: pulumi.decodeOptionalInput(
        map['allowClassicOperations'],
        pulumi.decodeBool,
      ),
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitAuthorization.fromMap,
        ),
      ),
      bandwidthInGbps: pulumi.decodeOptionalInput(
        map['bandwidthInGbps'],
        pulumi.decodeNumber,
      ),
      circuitName: pulumi.decodeOptionalInput(
        map['circuitName'],
        pulumi.decodeString,
      ),
      circuitProvisioningState: pulumi.decodeOptionalInput(
        map['circuitProvisioningState'],
        pulumi.decodeString,
      ),
      enableDirectPortRateLimit: pulumi.decodeOptionalInput(
        map['enableDirectPortRateLimit'],
        pulumi.decodeBool,
      ),
      expressRoutePort: pulumi.decodeOptionalObjectInput(
        map['expressRoutePort'],
        SubResource.fromMap,
      ),
      gatewayManagerEtag: pulumi.decodeOptionalInput(
        map['gatewayManagerEtag'],
        pulumi.decodeString,
      ),
      globalReachEnabled: pulumi.decodeOptionalInput(
        map['globalReachEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      peerings: pulumi.decodeOptionalInput(
        map['peerings'],
        (value) =>
            pulumi.decodeObjectList(value, ExpressRouteCircuitPeering.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceKey: pulumi.decodeOptionalInput(
        map['serviceKey'],
        pulumi.decodeString,
      ),
      serviceProviderNotes: pulumi.decodeOptionalInput(
        map['serviceProviderNotes'],
        pulumi.decodeString,
      ),
      serviceProviderProperties: pulumi.decodeOptionalObjectInput(
        map['serviceProviderProperties'],
        ExpressRouteCircuitServiceProviderProperties.fromMap,
      ),
      serviceProviderProvisioningState: pulumi.decodeOptionalInput(
        map['serviceProviderProvisioningState'],
        (value) => value,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ExpressRouteCircuitSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
