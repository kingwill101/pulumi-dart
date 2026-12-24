// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getPrivateZone.
class const GetPrivateZoneResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ETag of the zone.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Private zone internal Id
  final String? internalId,

  /// The Azure Region where the resource lives
  final String? location,

  /// The maximum number of record sets that can be created in this Private DNS zone. This is a read-only property and any attempt to set this value will be ignored.
  final double? maxNumberOfRecordSets,

  /// The maximum number of virtual networks that can be linked to this Private DNS zone. This is a read-only property and any attempt to set this value will be ignored.
  final double? maxNumberOfVirtualNetworkLinks,

  /// The maximum number of virtual networks that can be linked to this Private DNS zone with registration enabled. This is a read-only property and any attempt to set this value will be ignored.
  final double? maxNumberOfVirtualNetworkLinksWithRegistration,

  /// The name of the resource
  final String? name,

  /// The current number of record sets in this Private DNS zone. This is a read-only property and any attempt to set this value will be ignored.
  final double? numberOfRecordSets,

  /// The current number of virtual networks that are linked to this Private DNS zone. This is a read-only property and any attempt to set this value will be ignored.
  final double? numberOfVirtualNetworkLinks,

  /// The current number of virtual networks that are linked to this Private DNS zone with registration enabled. This is a read-only property and any attempt to set this value will be ignored.
  final double? numberOfVirtualNetworkLinksWithRegistration,

  /// The provisioning state of the resource. This is a read-only property and any attempt to set this value will be ignored.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'internalId': ?internalId,
      'location': ?location,
      'maxNumberOfRecordSets': ?maxNumberOfRecordSets,
      'maxNumberOfVirtualNetworkLinks': ?maxNumberOfVirtualNetworkLinks,
      'maxNumberOfVirtualNetworkLinksWithRegistration':
          ?maxNumberOfVirtualNetworkLinksWithRegistration,
      'name': ?name,
      'numberOfRecordSets': ?numberOfRecordSets,
      'numberOfVirtualNetworkLinks': ?numberOfVirtualNetworkLinks,
      'numberOfVirtualNetworkLinksWithRegistration':
          ?numberOfVirtualNetworkLinksWithRegistration,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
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
      internalId: pulumi.decodeOptional(map['internalId'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxNumberOfRecordSets: pulumi.decodeOptional(
        map['maxNumberOfRecordSets'],
        pulumi.decodeNumber,
      ),
      maxNumberOfVirtualNetworkLinks: pulumi.decodeOptional(
        map['maxNumberOfVirtualNetworkLinks'],
        pulumi.decodeNumber,
      ),
      maxNumberOfVirtualNetworkLinksWithRegistration: pulumi.decodeOptional(
        map['maxNumberOfVirtualNetworkLinksWithRegistration'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfRecordSets: pulumi.decodeOptional(
        map['numberOfRecordSets'],
        pulumi.decodeNumber,
      ),
      numberOfVirtualNetworkLinks: pulumi.decodeOptional(
        map['numberOfVirtualNetworkLinks'],
        pulumi.decodeNumber,
      ),
      numberOfVirtualNetworkLinksWithRegistration: pulumi.decodeOptional(
        map['numberOfVirtualNetworkLinksWithRegistration'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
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
    );
  }
}
