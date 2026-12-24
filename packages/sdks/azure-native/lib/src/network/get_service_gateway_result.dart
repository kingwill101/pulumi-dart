// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_target_address_properties_format_response.dart';
import 'service_gateway_sku_response.dart';
import 'system_data_response.dart';
import 'virtual_network_response.dart';

/// Result data returned by getServiceGateway.
class const GetServiceGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the service gateway resource.
  final String? provisioningState,

  /// The resource GUID property of the service gateway resource.
  final String? resourceGuid,

  /// Route Target address of Service gateway
  final RouteTargetAddressPropertiesFormatResponse? routeTargetAddress,

  /// Route Target address V6 of Service gateway
  final RouteTargetAddressPropertiesFormatResponse? routeTargetAddressV6,

  /// The service gateway SKU.
  final ServiceGatewaySkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Reference to an existing virtual network.
  final VirtualNetworkResponse? virtualNetwork,

  /// A list of availability zones denoting the zone in which service gateway should be deployed.
  ///
  /// - The zone values must be provided as strings representing numeric identifiers like "1", "2", "3" etc.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'routeTargetAddress': ?routeTargetAddress?.toMap(),
      'routeTargetAddressV6': ?routeTargetAddressV6?.toMap(),
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNetwork': ?virtualNetwork?.toMap(),
      'zones': ?zones,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      routeTargetAddress: pulumi.decodeNullableObject(
        map['routeTargetAddress'],
        RouteTargetAddressPropertiesFormatResponse.fromMap,
      ),
      routeTargetAddressV6: pulumi.decodeNullableObject(
        map['routeTargetAddressV6'],
        RouteTargetAddressPropertiesFormatResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ServiceGatewaySkuResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetwork: pulumi.decodeNullableObject(
        map['virtualNetwork'],
        VirtualNetworkResponse.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
