// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'property_definition_response.dart';
import 'relationship_type_mapping_response.dart';

/// Result data returned by getRelationship.
class const GetRelationshipResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Relationship Cardinality.
  final String? cardinality,

  /// Localized descriptions for the Relationship.
  final Map<String, String>? description,

  /// Localized display name for the Relationship.
  final Map<String, String>? displayName,

  /// The expiry date time in UTC.
  final String? expiryDateTimeUtc,

  /// The properties of the Relationship.
  final List<PropertyDefinitionResponse>? fields,

  /// Resource ID.
  final String? id,

  /// Optional property to be used to map fields in profile to their strong ids in related profile.
  final List<RelationshipTypeMappingResponse>? lookupMappings,

  /// Resource name.
  final String? name,

  /// Profile type.
  final String? profileType,

  /// Provisioning state.
  final String? provisioningState,

  /// Related profile being referenced.
  final String? relatedProfileType,

  /// The relationship guid id.
  final String? relationshipGuidId,

  /// The Relationship name.
  final String? relationshipName,

  /// The hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cardinality': ?cardinality,
      'description': ?description,
      'displayName': ?displayName,
      'expiryDateTimeUtc': ?expiryDateTimeUtc,
      'fields': ?switch (fields) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PropertyDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lookupMappings': ?switch (lookupMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RelationshipTypeMappingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'profileType': ?profileType,
      'provisioningState': ?provisioningState,
      'relatedProfileType': ?relatedProfileType,
      'relationshipGuidId': ?relationshipGuidId,
      'relationshipName': ?relationshipName,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cardinality: pulumi.decodeOptional(
        map['cardinality'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expiryDateTimeUtc: pulumi.decodeOptional(
        map['expiryDateTimeUtc'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptional(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, PropertyDefinitionResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lookupMappings: pulumi.decodeOptional(
        map['lookupMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          RelationshipTypeMappingResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileType: pulumi.decodeOptional(
        map['profileType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      relatedProfileType: pulumi.decodeOptional(
        map['relatedProfileType'],
        pulumi.decodeString,
      ),
      relationshipGuidId: pulumi.decodeOptional(
        map['relationshipGuidId'],
        pulumi.decodeString,
      ),
      relationshipName: pulumi.decodeOptional(
        map['relationshipName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
