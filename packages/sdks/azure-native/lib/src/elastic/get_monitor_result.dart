// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties_response.dart';
import 'monitor_properties_response.dart';
import 'resource_sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMonitor.
class const GetMonitorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ARM id of the monitor resource.
  final String? id,

  /// Identity properties of the monitor resource.
  final IdentityPropertiesResponse? identity,

  /// The location of the monitor resource
  final String? location,

  /// Name of the monitor resource.
  final String? name,

  /// Properties of the monitor resource.
  final MonitorPropertiesResponse? properties,

  /// SKU of the monitor resource.
  final ResourceSkuResponse? sku,

  /// The system metadata relating to this resource
  final SystemDataResponse? systemData,

  /// The tags of the monitor resource.
  final Map<String, String>? tags,

  /// The type of the monitor resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        MonitorPropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], ResourceSkuResponse.fromMap),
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
