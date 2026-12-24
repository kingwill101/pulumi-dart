// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_service_environment_properties_response.dart';
import 'integration_service_environment_sku_response.dart';
import 'managed_service_identity_response.dart';

/// Result data returned by getIntegrationServiceEnvironment.
class const GetIntegrationServiceEnvironmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource id.
  final String? id,

  /// Managed service identity properties.
  final ManagedServiceIdentityResponse? identity,

  /// The resource location.
  final String? location,

  /// Gets the resource name.
  final String? name,

  /// The integration service environment properties.
  final IntegrationServiceEnvironmentPropertiesResponse? properties,

  /// The sku.
  final IntegrationServiceEnvironmentSkuResponse? sku,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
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
        IntegrationServiceEnvironmentPropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        IntegrationServiceEnvironmentSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
