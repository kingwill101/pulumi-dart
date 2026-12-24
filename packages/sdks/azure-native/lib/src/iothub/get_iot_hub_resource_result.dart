// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_identity_response.dart';
import 'iot_hub_properties_response.dart';
import 'iot_hub_sku_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIotHubResource.
class const GetIotHubResourceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal ETag convention.
  final String? etag,

  /// The resource identifier.
  final String? id,

  /// The managed identities for the IotHub.
  final ArmIdentityResponse? identity,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// IotHub properties
  final IotHubPropertiesResponse? properties,

  /// IotHub SKU info
  final IotHubSkuInfoResponse? sku,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'sku': ?sku?.toMap(),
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ArmIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        IotHubPropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        IotHubSkuInfoResponse.fromMap,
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
