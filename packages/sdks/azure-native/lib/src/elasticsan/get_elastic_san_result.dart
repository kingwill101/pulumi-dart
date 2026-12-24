// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getElasticSan.
class const GetElasticSanResult({
  /// Logical zone for Elastic San resource; example: ["1"].
  final List<String>? availabilityZones,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Base size of the Elastic San appliance in TiB.
  final double? baseSizeTiB,

  /// Extended size of the Elastic San appliance in TiB.
  final double? extendedCapacitySizeTiB,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The list of Private Endpoint Connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// State of the operation on the resource.
  final String? provisioningState,

  /// Allow or disallow public network access to ElasticSan. Value is optional but if passed in, must be 'Enabled' or 'Disabled'.
  final String? publicNetworkAccess,

  /// resource sku
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Total Provisioned IOPS of the Elastic San appliance.
  final double? totalIops,

  /// Total Provisioned MBps Elastic San appliance.
  final double? totalMBps,

  /// Total size of the Elastic San appliance in TB.
  final double? totalSizeTiB,

  /// Total size of the provisioned Volumes in GiB.
  final double? totalVolumeSizeGiB,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Total number of volume groups in this Elastic San appliance.
  final double? volumeGroupCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'azureApiVersion': ?azureApiVersion,
      'baseSizeTiB': ?baseSizeTiB,
      'extendedCapacitySizeTiB': ?extendedCapacitySizeTiB,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'totalIops': ?totalIops,
      'totalMBps': ?totalMBps,
      'totalSizeTiB': ?totalSizeTiB,
      'totalVolumeSizeGiB': ?totalVolumeSizeGiB,
      'type': ?type,
      'volumeGroupCount': ?volumeGroupCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      baseSizeTiB: pulumi.decodeOptional(
        map['baseSizeTiB'],
        pulumi.decodeNumber,
      ),
      extendedCapacitySizeTiB: pulumi.decodeOptional(
        map['extendedCapacitySizeTiB'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalIops: pulumi.decodeOptional(map['totalIops'], pulumi.decodeNumber),
      totalMBps: pulumi.decodeOptional(map['totalMBps'], pulumi.decodeNumber),
      totalSizeTiB: pulumi.decodeOptional(
        map['totalSizeTiB'],
        pulumi.decodeNumber,
      ),
      totalVolumeSizeGiB: pulumi.decodeOptional(
        map['totalVolumeSizeGiB'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumeGroupCount: pulumi.decodeOptional(
        map['volumeGroupCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
