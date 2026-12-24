// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSchemaRegistry.
class const GetSchemaRegistryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Exact time the Schema Group was created.
  final String? createdAtUtc,

  /// The ETag value.
  final String? eTag,

  /// dictionary object for SchemaGroup group properties
  final Map<String, String>? groupProperties,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,
  final String? schemaCompatibility,
  final String? schemaType,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.EventHub/Namespaces" or "Microsoft.EventHub/Namespaces/EventHubs"
  final String? type,

  /// Exact time the Schema Group was updated
  final String? updatedAtUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAtUtc': ?createdAtUtc,
      'eTag': ?eTag,
      'groupProperties': ?groupProperties,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'schemaCompatibility': ?schemaCompatibility,
      'schemaType': ?schemaType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedAtUtc': ?updatedAtUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAtUtc: pulumi.decodeOptional(
        map['createdAtUtc'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      groupProperties: pulumi.decodeOptional(
        map['groupProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schemaCompatibility: pulumi.decodeOptional(
        map['schemaCompatibility'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeOptional(map['schemaType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAtUtc: pulumi.decodeOptional(
        map['updatedAtUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
