// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_express_route_circuit_peering.dart';
import 'get_express_route_circuit_service_provider_property.dart';
import 'get_express_route_circuit_sku.dart';

/// Result data returned by getExpressRouteCircuit.
class const GetExpressRouteCircuitResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location where the ExpressRoute circuit exists
  final String? location,
  final String? name,

  /// A `peerings` block for the ExpressRoute circuit as documented below
  final List<GetExpressRouteCircuitPeering>? peerings,
  final String? resourceGroupName,

  /// The string needed by the service provider to provision the ExpressRoute circuit.
  final String? serviceKey,

  /// A `serviceProviderProperties` block for the ExpressRoute circuit as documented below
  final List<GetExpressRouteCircuitServiceProviderProperty>?
  serviceProviderProperties,

  /// The ExpressRoute circuit provisioning state from your chosen service provider. Possible values are `NotProvisioned`, `Provisioning`, `Provisioned`, and `Deprovisioning`.
  final String? serviceProviderProvisioningState,

  /// A `sku` block for the ExpressRoute circuit as documented below.
  final GetExpressRouteCircuitSku? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'peerings': ?switch (peerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExpressRouteCircuitPeering,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'serviceKey': ?serviceKey,
      'serviceProviderProperties': ?switch (serviceProviderProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExpressRouteCircuitServiceProviderProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceProviderProvisioningState': ?serviceProviderProvisioningState,
      'sku': ?sku?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerings: pulumi.decodeOptional(
        map['peerings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExpressRouteCircuitPeering.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceKey: pulumi.decodeOptional(map['serviceKey'], pulumi.decodeString),
      serviceProviderProperties: pulumi.decodeOptional(
        map['serviceProviderProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExpressRouteCircuitServiceProviderProperty.fromMap,
        ),
      ),
      serviceProviderProvisioningState: pulumi.decodeOptional(
        map['serviceProviderProvisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        GetExpressRouteCircuitSku.fromMap,
      ),
    );
  }
}
