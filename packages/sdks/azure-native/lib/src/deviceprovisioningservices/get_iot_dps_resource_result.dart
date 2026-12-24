// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_dps_properties_description_response.dart';
import 'iot_dps_sku_info_response.dart';
import 'managed_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIotDpsResource.
class const GetIotDpsResourceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal ETag convention.
  final String? etag,

  /// The resource identifier.
  final String? id,

  /// The managed identities for a provisioning service.
  final ManagedServiceIdentityResponse? identity,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// Service specific properties for a provisioning service
  final IotDpsPropertiesDescriptionResponse? properties,

  /// The resource group of the resource.
  final String? resourcegroup,

  /// Sku info for a provisioning Service.
  final IotDpsSkuInfoResponse? sku,

  /// The subscription id of the resource.
  final String? subscriptionid,

  /// Metadata pertaining to creation and last modification of the resource.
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
      'resourcegroup': ?resourcegroup,
      'sku': ?sku?.toMap(),
      'subscriptionid': ?subscriptionid,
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
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        IotDpsPropertiesDescriptionResponse.fromMap,
      ),
      resourcegroup: pulumi.decodeOptional(
        map['resourcegroup'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        IotDpsSkuInfoResponse.fromMap,
      ),
      subscriptionid: pulumi.decodeOptional(
        map['subscriptionid'],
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
