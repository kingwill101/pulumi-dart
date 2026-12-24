// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_settings_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by listChannelWithKeys.
class const ListChannelWithKeysResult({
  /// Changed time of the resource
  final String? changedTime,

  /// Entity tag of the resource
  final String? entityTag,

  /// Entity Tag.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Required. Gets or sets the Kind of the resource.
  final String? kind,

  /// Specifies the location of the resource.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The set of properties specific to bot channel resource
  final dynamic properties,

  /// Provisioning state of the resource
  final String? provisioningState,

  /// The set of properties specific to bot channel resource
  final dynamic resource,

  /// Channel settings
  final ChannelSettingsResponse? setting,

  /// Gets or sets the SKU of the resource.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Contains resource tags defined as key/value pairs.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Entity zones
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changedTime': ?changedTime,
      'entityTag': ?entityTag,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'provisioningState': ?provisioningState,
      'resource': ?resource,
      'setting': ?setting?.toMap(),
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      entityTag: pulumi.decodeOptional(map['entityTag'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptional(map['resource'], (value) => value),
      setting: pulumi.decodeNullableObject(
        map['setting'],
        ChannelSettingsResponse.fromMap,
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
