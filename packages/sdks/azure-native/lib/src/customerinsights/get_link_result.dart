// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'participant_property_reference_response.dart';
import 'type_properties_mapping_response.dart';

/// Result data returned by getLink.
class const GetLinkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Localized descriptions for the Link.
  final Map<String, String>? description,

  /// Localized display name for the Link.
  final Map<String, String>? displayName,

  /// Resource ID.
  final String? id,

  /// The link name.
  final String? linkName,

  /// The set of properties mappings between the source and target Types.
  final List<TypePropertiesMappingResponse>? mappings,

  /// Resource name.
  final String? name,

  /// Determines whether this link is supposed to create or delete instances if Link is NOT Reference Only.
  final String? operationType,

  /// The properties that represent the participating profile.
  final List<ParticipantPropertyReferenceResponse>?
  participantPropertyReferences,

  /// Provisioning state.
  final String? provisioningState,

  /// Indicating whether the link is reference only link. This flag is ignored if the Mappings are defined. If the mappings are not defined and it is set to true, links processing will not create or update profiles.
  final bool? referenceOnly,

  /// Type of source entity.
  final String? sourceEntityType,

  /// Name of the source Entity Type.
  final String? sourceEntityTypeName,

  /// Type of target entity.
  final String? targetEntityType,

  /// Name of the target Entity Type.
  final String? targetEntityTypeName,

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
      'linkName': ?linkName,
      'mappings': ?switch (mappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TypePropertiesMappingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'operationType': ?operationType,
      'participantPropertyReferences': ?switch (participantPropertyReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ParticipantPropertyReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'referenceOnly': ?referenceOnly,
      'sourceEntityType': ?sourceEntityType,
      'sourceEntityTypeName': ?sourceEntityTypeName,
      'targetEntityType': ?targetEntityType,
      'targetEntityTypeName': ?targetEntityTypeName,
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
      linkName: pulumi.decodeOptional(map['linkName'], pulumi.decodeString),
      mappings: pulumi.decodeOptional(
        map['mappings'],
        (value) => pulumi.decodeObjectList(
          value,
          TypePropertiesMappingResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationType: pulumi.decodeOptional(
        map['operationType'],
        pulumi.decodeString,
      ),
      participantPropertyReferences: pulumi.decodeOptional(
        map['participantPropertyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ParticipantPropertyReferenceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      referenceOnly: pulumi.decodeOptional(
        map['referenceOnly'],
        pulumi.decodeBool,
      ),
      sourceEntityType: pulumi.decodeOptional(
        map['sourceEntityType'],
        pulumi.decodeString,
      ),
      sourceEntityTypeName: pulumi.decodeOptional(
        map['sourceEntityTypeName'],
        pulumi.decodeString,
      ),
      targetEntityType: pulumi.decodeOptional(
        map['targetEntityType'],
        pulumi.decodeString,
      ),
      targetEntityTypeName: pulumi.decodeOptional(
        map['targetEntityTypeName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
