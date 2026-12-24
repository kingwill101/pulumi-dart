// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hybrid_compute_private_link_scope_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPrivateLinkScope.
class const GetPrivateLinkScopeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Azure resource name
  final String? name,

  /// Properties that define a Azure Arc PrivateLinkScope resource.
  final HybridComputePrivateLinkScopePropertiesResponse? properties,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Azure resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        HybridComputePrivateLinkScopePropertiesResponse.fromMap,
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
