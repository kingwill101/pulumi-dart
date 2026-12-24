// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signing_key_response.dart';
import 'sub_resource_response.dart';
import 'system_data_response.dart';

/// Result data returned by getZone.
class GetZoneResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The etag of the zone.
  final String? etag;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// The maximum number of record sets that can be created in this DNS zone.  This is a read-only property and any attempt to set this value will be ignored.
  final double? maxNumberOfRecordSets;

  /// The maximum number of records per record set that can be created in this DNS zone.  This is a read-only property and any attempt to set this value will be ignored.
  final double? maxNumberOfRecordsPerRecordSet;

  /// The name of the resource
  final String? name;

  /// The name servers for this DNS zone. This is a read-only property and any attempt to set this value will be ignored.
  final List<String>? nameServers;

  /// The current number of record sets in this DNS zone.  This is a read-only property and any attempt to set this value will be ignored.
  final double? numberOfRecordSets;

  /// A list of references to virtual networks that register hostnames in this DNS zone. This is a only when ZoneType is Private.
  final List<SubResourceResponse>? registrationVirtualNetworks;

  /// A list of references to virtual networks that resolve records in this DNS zone. This is a only when ZoneType is Private.
  final List<SubResourceResponse>? resolutionVirtualNetworks;

  /// The list of signing keys.
  final List<SigningKeyResponse>? signingKeys;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The type of this DNS zone (Public or Private).
  final String? zoneType;

  /// Creates a new [GetZoneResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [etag] The etag of the zone.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [location] The geo-location where the resource lives
  /// [maxNumberOfRecordSets] The maximum number of record sets that can be created in this DNS zone.  This is a read-only property and any attempt to set this value will be ignored.
  /// [maxNumberOfRecordsPerRecordSet] The maximum number of records per record set that can be created in this DNS zone.  This is a read-only property and any attempt to set this value will be ignored.
  /// [name] The name of the resource
  /// [nameServers] The name servers for this DNS zone. This is a read-only property and any attempt to set this value will be ignored.
  /// [numberOfRecordSets] The current number of record sets in this DNS zone.  This is a read-only property and any attempt to set this value will be ignored.
  /// [registrationVirtualNetworks] A list of references to virtual networks that register hostnames in this DNS zone. This is a only when ZoneType is Private.
  /// [resolutionVirtualNetworks] A list of references to virtual networks that resolve records in this DNS zone. This is a only when ZoneType is Private.
  /// [signingKeys] The list of signing keys.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [zoneType] The type of this DNS zone (Public or Private).
  new({
    this.azureApiVersion,
    this.etag,
    this.id,
    this.location,
    this.maxNumberOfRecordSets,
    this.maxNumberOfRecordsPerRecordSet,
    this.name,
    this.nameServers,
    this.numberOfRecordSets,
    this.registrationVirtualNetworks,
    this.resolutionVirtualNetworks,
    this.signingKeys,
    this.systemData,
    this.tags,
    this.type,
    String? zoneType,
  }) : zoneType = zoneType ?? 'Public';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'maxNumberOfRecordSets': ?maxNumberOfRecordSets,
      'maxNumberOfRecordsPerRecordSet': ?maxNumberOfRecordsPerRecordSet,
      'name': ?name,
      'nameServers': ?nameServers,
      'numberOfRecordSets': ?numberOfRecordSets,
      'registrationVirtualNetworks': ?switch (registrationVirtualNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resolutionVirtualNetworks': ?switch (resolutionVirtualNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'signingKeys': ?switch (signingKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SigningKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zoneType': ?zoneType,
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
      maxNumberOfRecordSets: pulumi.decodeOptional(
        map['maxNumberOfRecordSets'],
        pulumi.decodeNumber,
      ),
      maxNumberOfRecordsPerRecordSet: pulumi.decodeOptional(
        map['maxNumberOfRecordsPerRecordSet'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfRecordSets: pulumi.decodeOptional(
        map['numberOfRecordSets'],
        pulumi.decodeNumber,
      ),
      registrationVirtualNetworks: pulumi.decodeOptional(
        map['registrationVirtualNetworks'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      resolutionVirtualNetworks: pulumi.decodeOptional(
        map['resolutionVirtualNetworks'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      signingKeys: pulumi.decodeOptional(
        map['signingKeys'],
        (value) => pulumi.decodeObjectList(value, SigningKeyResponse.fromMap),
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
      zoneType: pulumi.decodeOptional(map['zoneType'], pulumi.decodeString),
    );
  }
}
