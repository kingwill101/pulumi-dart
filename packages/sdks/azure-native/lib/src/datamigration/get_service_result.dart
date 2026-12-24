// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// The time delay before the service is auto-stopped when idle.
  final String? autoStopDelay,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Whether service resources should be deleted when stopped. (Turned on by default)
  final bool? deleteResourcesOnStop,

  /// HTTP strong entity tag value. Ignored if submitted
  final String? etag,
  final String? id,

  /// The resource kind. Only 'vm' (the default) is supported.
  final String? kind,
  final String? location,
  final String? name,

  /// The resource's provisioning state
  final String? provisioningState,

  /// The public key of the service, used to encrypt secrets sent to the service
  final String? publicKey,

  /// Service SKU
  final ServiceSkuResponse? sku,
  final SystemDataResponse? systemData,
  final Map<String, String>? tags,
  final String? type,

  /// The ID of the Microsoft.Network/networkInterfaces resource which the service have
  final String? virtualNicId,

  /// The ID of the Microsoft.Network/virtualNetworks/subnets resource to which the service should be joined
  final String? virtualSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoStopDelay': ?autoStopDelay,
      'azureApiVersion': ?azureApiVersion,
      'deleteResourcesOnStop': ?deleteResourcesOnStop,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publicKey': ?publicKey,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNicId': ?virtualNicId,
      'virtualSubnetId': ?virtualSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoStopDelay: pulumi.decodeOptional(
        map['autoStopDelay'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deleteResourcesOnStop: pulumi.decodeOptional(
        map['deleteResourcesOnStop'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptional(map['publicKey'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(map['sku'], ServiceSkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNicId: pulumi.decodeOptional(
        map['virtualNicId'],
        pulumi.decodeString,
      ),
      virtualSubnetId: pulumi.decodeOptional(
        map['virtualSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
