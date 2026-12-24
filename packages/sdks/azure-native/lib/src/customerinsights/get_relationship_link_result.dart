// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'participant_profile_property_reference_response.dart';
import 'relationship_link_field_mapping_response.dart';

/// Result data returned by getRelationshipLink.
class const GetRelationshipLinkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Localized descriptions for the Relationship Link.
  final Map<String, String>? description,

  /// Localized display name for the Relationship Link.
  final Map<String, String>? displayName,

  /// Resource ID.
  final String? id,

  /// The InteractionType associated with the Relationship Link.
  final String? interactionType,

  /// The name of the Relationship Link.
  final String? linkName,

  /// The mappings between Interaction and Relationship fields.
  final List<RelationshipLinkFieldMappingResponse>? mappings,

  /// Resource name.
  final String? name,

  /// The property references for the Profile of the Relationship.
  final List<ParticipantProfilePropertyReferenceResponse>?
  profilePropertyReferences,

  /// Provisioning state.
  final String? provisioningState,

  /// The property references for the Related Profile of the Relationship.
  final List<ParticipantProfilePropertyReferenceResponse>?
  relatedProfilePropertyReferences,

  /// The relationship guid id.
  final String? relationshipGuidId,

  /// The Relationship associated with the Link.
  final String? relationshipName,

  /// The hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'interactionType': ?interactionType,
      'linkName': ?linkName,
      'mappings': ?switch (mappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RelationshipLinkFieldMappingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'profilePropertyReferences': ?switch (profilePropertyReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ParticipantProfilePropertyReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'relatedProfilePropertyReferences':
          ?switch (relatedProfilePropertyReferences) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ParticipantProfilePropertyReferenceResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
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
      description: pulumi.decodeOptional(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interactionType: pulumi.decodeOptional(
        map['interactionType'],
        pulumi.decodeString,
      ),
      linkName: pulumi.decodeOptional(map['linkName'], pulumi.decodeString),
      mappings: pulumi.decodeOptional(
        map['mappings'],
        (value) => pulumi.decodeObjectList(
          value,
          RelationshipLinkFieldMappingResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profilePropertyReferences: pulumi.decodeOptional(
        map['profilePropertyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ParticipantProfilePropertyReferenceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      relatedProfilePropertyReferences: pulumi.decodeOptional(
        map['relatedProfilePropertyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ParticipantProfilePropertyReferenceResponse.fromMap,
        ),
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
