// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_sku.dart';

/// Input properties used for looking up and filtering ExpressRouteCircuit resources.
class const ExpressRouteCircuitState({
  /// Allow the circuit to interact with classic (RDFE) resources. Defaults to `false`.
  final pulumi.Input<bool?>? allowClassicOperations,

  /// The authorization key. This can be used to set up an ExpressRoute Circuit with an ExpressRoute Port from another subscription.
  final pulumi.Input<String?>? authorizationKey,

  /// The bandwidth in Gbps of the circuit being created on the Express Route Port.
  ///
  /// &gt; **Note:** The `expressRoutePortId` and the `bandwidthInGbps` should be set together and they conflict with `serviceProviderName`, `peeringLocation` and `bandwidthInMbps`.
  final pulumi.Input<double?>? bandwidthInGbps,

  /// The bandwidth in Mbps of the circuit being created on the Service Provider.
  ///
  /// &gt; **Note:** Once you increase your bandwidth, you will not be able to decrease it to its previous value.
  ///
  /// &gt; **Note:** The `serviceProviderName`, the `peeringLocation` and the `bandwidthInMbps` should be set together and they conflict with `expressRoutePortId` and `bandwidthInGbps`.
  final pulumi.Input<int?>? bandwidthInMbps,

  /// The ID of the Express Route Port this Express Route Circuit is based on. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? expressRoutePortId,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the ExpressRoute circuit. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the peering location and **not** the Azure resource location. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? peeringLocation,

  /// Enable [rate limiting](https://learn.microsoft.com/en-us/azure/expressroute/rate-limit) for the circuit. Only works with ExpressRoute Ports. Defaults to `false`.
  final pulumi.Input<bool?>? rateLimitingEnabled,

  /// The name of the resource group in which to create the ExpressRoute circuit. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The string needed by the service provider to provision the ExpressRoute circuit.
  final pulumi.Input<String?>? serviceKey,

  /// The name of the ExpressRoute Service Provider. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serviceProviderName,

  /// The ExpressRoute circuit provisioning state from your chosen service provider. Possible values are `NotProvisioned`, `Provisioning`, `Provisioned`, and `Deprovisioning`.
  final pulumi.Input<String?>? serviceProviderProvisioningState,

  /// A `sku` block for the ExpressRoute circuit as documented below.
  final pulumi.Input<ExpressRouteCircuitSku?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClassicOperations': ?allowClassicOperations,
      'authorizationKey': ?authorizationKey,
      'bandwidthInGbps': ?bandwidthInGbps,
      'bandwidthInMbps': ?bandwidthInMbps,
      'expressRoutePortId': ?expressRoutePortId,
      'location': ?location,
      'name': ?name,
      'peeringLocation': ?peeringLocation,
      'rateLimitingEnabled': ?rateLimitingEnabled,
      'resourceGroupName': ?resourceGroupName,
      'serviceKey': ?serviceKey,
      'serviceProviderName': ?serviceProviderName,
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
      bandwidthInGbps: pulumi.decodeOptionalInput(
        map['bandwidthInGbps'],
        pulumi.decodeNumber,
      ),
      bandwidthInMbps: pulumi.decodeOptionalInput(
        map['bandwidthInMbps'],
        pulumi.decodeInt,
      ),
      expressRoutePortId: pulumi.decodeOptionalInput(
        map['expressRoutePortId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peeringLocation: pulumi.decodeOptionalInput(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      rateLimitingEnabled: pulumi.decodeOptionalInput(
        map['rateLimitingEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceKey: pulumi.decodeOptionalInput(
        map['serviceKey'],
        pulumi.decodeString,
      ),
      serviceProviderName: pulumi.decodeOptionalInput(
        map['serviceProviderName'],
        pulumi.decodeString,
      ),
      serviceProviderProvisioningState: pulumi.decodeOptionalInput(
        map['serviceProviderProvisioningState'],
        pulumi.decodeString,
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
