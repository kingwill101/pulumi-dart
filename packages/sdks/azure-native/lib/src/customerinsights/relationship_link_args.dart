// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'participant_profile_property_reference.dart';
import 'relationship_link_field_mapping.dart';

/// {@template pulumi_customerinsights_relationship_link_args_doc}
/// The set of arguments for RelationshipLink.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_relationship_link_args_doc}
class const RelationshipLinkArgs({
  /// Localized descriptions for the Relationship Link.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display name for the Relationship Link.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The InteractionType associated with the Relationship Link.
  required final pulumi.Input<String> interactionType,

  /// The mappings between Interaction and Relationship fields.
  final pulumi.Input<List<RelationshipLinkFieldMapping>?>? mappings,

  /// The property references for the Profile of the Relationship.
  required final pulumi.Input<List<ParticipantProfilePropertyReference>>
  profilePropertyReferences,

  /// The property references for the Related Profile of the Relationship.
  required final pulumi.Input<List<ParticipantProfilePropertyReference>>
  relatedProfilePropertyReferences,

  /// The name of the relationship link.
  final pulumi.Input<String?>? relationshipLinkName,

  /// The Relationship associated with the Link.
  required final pulumi.Input<String> relationshipName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'hubName': hubName,
      'interactionType': interactionType,
      'mappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<RelationshipLinkFieldMapping>,
            List<Map<String, dynamic>>
          >(
            mappings,
            (value) =>
                pulumi.Input.encodeList<
                  RelationshipLinkFieldMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profilePropertyReferences':
          pulumi.Input.mapInputValue<
            List<ParticipantProfilePropertyReference>,
            List<Map<String, dynamic>>
          >(
            profilePropertyReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ParticipantProfilePropertyReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relatedProfilePropertyReferences':
          pulumi.Input.mapInputValue<
            List<ParticipantProfilePropertyReference>,
            List<Map<String, dynamic>>
          >(
            relatedProfilePropertyReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ParticipantProfilePropertyReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relationshipLinkName': ?relationshipLinkName,
      'relationshipName': relationshipName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      interactionType: pulumi.decodeInput(
        map['interactionType'],
        pulumi.decodeString,
      ),
      mappings: pulumi.decodeOptionalInput(
        map['mappings'],
        (value) => pulumi.decodeObjectList(
          value,
          RelationshipLinkFieldMapping.fromMap,
        ),
      ),
      profilePropertyReferences: pulumi.decodeInput(
        map['profilePropertyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ParticipantProfilePropertyReference.fromMap,
        ),
      ),
      relatedProfilePropertyReferences: pulumi.decodeInput(
        map['relatedProfilePropertyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ParticipantProfilePropertyReference.fromMap,
        ),
      ),
      relationshipLinkName: pulumi.decodeOptionalInput(
        map['relationshipLinkName'],
        pulumi.decodeString,
      ),
      relationshipName: pulumi.decodeInput(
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
