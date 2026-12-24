// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cardinality_types.dart';
import 'property_definition.dart';
import 'relationship_type_mapping.dart';

/// {@template pulumi_customerinsights_relationship_args_doc}
/// The set of arguments for Relationship.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_relationship_args_doc}
class const RelationshipArgs({
  /// The Relationship Cardinality.
  final pulumi.Input<CardinalityTypes?>? cardinality,

  /// Localized descriptions for the Relationship.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display name for the Relationship.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The expiry date time in UTC.
  final pulumi.Input<String?>? expiryDateTimeUtc,

  /// The properties of the Relationship.
  final pulumi.Input<List<PropertyDefinition>?>? fields,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// Optional property to be used to map fields in profile to their strong ids in related profile.
  final pulumi.Input<List<RelationshipTypeMapping>?>? lookupMappings,

  /// Profile type.
  required final pulumi.Input<String> profileType,

  /// Related profile being referenced.
  required final pulumi.Input<String> relatedProfileType,

  /// The name of the Relationship.
  final pulumi.Input<String?>? relationshipName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardinality':
          ?pulumi.Input.mapOptionalInputValue<CardinalityTypes, String>(
            cardinality,
            (value) => value.wireValue,
          ),
      'description': ?description,
      'displayName': ?displayName,
      'expiryDateTimeUtc': ?expiryDateTimeUtc,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<PropertyDefinition>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  PropertyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hubName': hubName,
      'lookupMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<RelationshipTypeMapping>,
            List<Map<String, dynamic>>
          >(
            lookupMappings,
            (value) =>
                pulumi.Input.encodeList<
                  RelationshipTypeMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profileType': profileType,
      'relatedProfileType': relatedProfileType,
      'relationshipName': ?relationshipName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardinality: pulumi.decodeEnumOptionalInput(
        map['cardinality'],
        CardinalityTypes.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expiryDateTimeUtc: pulumi.decodeOptionalInput(
        map['expiryDateTimeUtc'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, PropertyDefinition.fromMap),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      lookupMappings: pulumi.decodeOptionalInput(
        map['lookupMappings'],
        (value) =>
            pulumi.decodeObjectList(value, RelationshipTypeMapping.fromMap),
      ),
      profileType: pulumi.decodeInput(map['profileType'], pulumi.decodeString),
      relatedProfileType: pulumi.decodeInput(
        map['relatedProfileType'],
        pulumi.decodeString,
      ),
      relationshipName: pulumi.decodeOptionalInput(
        map['relationshipName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
