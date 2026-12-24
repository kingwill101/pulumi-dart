// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_target_address_properties_format.dart';
import 'service_gateway_sku.dart';
import 'virtual_network.dart';

/// {@template pulumi_network_service_gateway_args_doc}
/// The set of arguments for ServiceGateway.
/// {@endtemplate}
/// {@macro pulumi_network_service_gateway_args_doc}
class const ServiceGatewayArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Route Target address of Service gateway
  final pulumi.Input<RouteTargetAddressPropertiesFormat?>? routeTargetAddress,

  /// Route Target address V6 of Service gateway
  final pulumi.Input<RouteTargetAddressPropertiesFormat?>? routeTargetAddressV6,

  /// The name of the service gateway.
  final pulumi.Input<String?>? serviceGatewayName,

  /// The service gateway SKU.
  final pulumi.Input<ServiceGatewaySku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Reference to an existing virtual network.
  final pulumi.Input<VirtualNetwork?>? virtualNetwork,

  /// A list of availability zones denoting the zone in which service gateway should be deployed.
  ///
  /// - The zone values must be provided as strings representing numeric identifiers like "1", "2", "3" etc.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'routeTargetAddress':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTargetAddressPropertiesFormat,
            Map<String, dynamic>
          >(routeTargetAddress, (value) => value.toMap()),
      'routeTargetAddressV6':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTargetAddressPropertiesFormat,
            Map<String, dynamic>
          >(routeTargetAddressV6, (value) => value.toMap()),
      'serviceGatewayName': ?serviceGatewayName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceGatewaySku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetwork,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTargetAddress: pulumi.decodeOptionalObjectInput(
        map['routeTargetAddress'],
        RouteTargetAddressPropertiesFormat.fromMap,
      ),
      routeTargetAddressV6: pulumi.decodeOptionalObjectInput(
        map['routeTargetAddressV6'],
        RouteTargetAddressPropertiesFormat.fromMap,
      ),
      serviceGatewayName: pulumi.decodeOptionalInput(
        map['serviceGatewayName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ServiceGatewaySku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        VirtualNetwork.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
