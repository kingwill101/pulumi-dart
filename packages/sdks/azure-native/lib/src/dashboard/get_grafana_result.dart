// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_grafana_properties_response.dart';
import 'managed_service_identity_response.dart';
import 'resource_sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGrafana.
class const GetGrafanaResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ARM id of the grafana resource
  final String? id,

  /// The managed identity of the grafana resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the grafana resource lives
  final String? location,

  /// Name of the grafana resource.
  final String? name,

  /// Properties specific to the grafana resource.
  final ManagedGrafanaPropertiesResponse? properties,

  /// The Sku of the grafana resource.
  final ResourceSkuResponse? sku,

  /// The system meta data relating to this grafana resource.
  final SystemDataResponse? systemData,

  /// The tags for grafana resource.
  final Map<String, String>? tags,

  /// The type of the grafana resource.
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
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ManagedGrafanaPropertiesResponse.fromMap,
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
