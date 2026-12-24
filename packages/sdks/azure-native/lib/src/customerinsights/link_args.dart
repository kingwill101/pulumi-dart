// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_type.dart';
import 'instance_operation_type.dart';
import 'participant_property_reference.dart';
import 'type_properties_mapping.dart';

/// {@template pulumi_customerinsights_link_args_doc}
/// The set of arguments for Link.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_link_args_doc}
class const LinkArgs({
  /// Localized descriptions for the Link.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display name for the Link.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the link.
  final pulumi.Input<String?>? linkName,

  /// The set of properties mappings between the source and target Types.
  final pulumi.Input<List<TypePropertiesMapping>?>? mappings,

  /// Determines whether this link is supposed to create or delete instances if Link is NOT Reference Only.
  final pulumi.Input<InstanceOperationType?>? operationType,

  /// The properties that represent the participating profile.
  required final pulumi.Input<List<ParticipantPropertyReference>>
  participantPropertyReferences,

  /// Indicating whether the link is reference only link. This flag is ignored if the Mappings are defined. If the mappings are not defined and it is set to true, links processing will not create or update profiles.
  final pulumi.Input<bool?>? referenceOnly,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Type of source entity.
  required final pulumi.Input<EntityType> sourceEntityType,

  /// Name of the source Entity Type.
  required final pulumi.Input<String> sourceEntityTypeName,

  /// Type of target entity.
  required final pulumi.Input<EntityType> targetEntityType,

  /// Name of the target Entity Type.
  required final pulumi.Input<String> targetEntityTypeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'hubName': hubName,
      'linkName': ?linkName,
      'mappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<TypePropertiesMapping>,
            List<Map<String, dynamic>>
          >(
            mappings,
            (value) =>
                pulumi.Input.encodeList<
                  TypePropertiesMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operationType':
          ?pulumi.Input.mapOptionalInputValue<InstanceOperationType, String>(
            operationType,
            (value) => value.wireValue,
          ),
      'participantPropertyReferences':
          pulumi.Input.mapInputValue<
            List<ParticipantPropertyReference>,
            List<Map<String, dynamic>>
          >(
            participantPropertyReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ParticipantPropertyReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'referenceOnly': ?referenceOnly,
      'resourceGroupName': resourceGroupName,
      'sourceEntityType': pulumi.Input.mapInputValue<EntityType, String>(
        sourceEntityType,
        (value) => value.wireValue,
      ),
      'sourceEntityTypeName': sourceEntityTypeName,
      'targetEntityType': pulumi.Input.mapInputValue<EntityType, String>(
        targetEntityType,
        (value) => value.wireValue,
      ),
      'targetEntityTypeName': targetEntityTypeName,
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
      linkName: pulumi.decodeOptionalInput(
        map['linkName'],
        pulumi.decodeString,
      ),
      mappings: pulumi.decodeOptionalInput(
        map['mappings'],
        (value) =>
            pulumi.decodeObjectList(value, TypePropertiesMapping.fromMap),
      ),
      operationType: pulumi.decodeEnumOptionalInput(
        map['operationType'],
        InstanceOperationType.fromValue,
      ),
      participantPropertyReferences: pulumi.decodeInput(
        map['participantPropertyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ParticipantPropertyReference.fromMap,
        ),
      ),
      referenceOnly: pulumi.decodeOptionalInput(
        map['referenceOnly'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceEntityType: pulumi.decodeEnumInput(
        map['sourceEntityType'],
        EntityType.fromValue,
      ),
      sourceEntityTypeName: pulumi.decodeInput(
        map['sourceEntityTypeName'],
        pulumi.decodeString,
      ),
      targetEntityType: pulumi.decodeEnumInput(
        map['targetEntityType'],
        EntityType.fromValue,
      ),
      targetEntityTypeName: pulumi.decodeInput(
        map['targetEntityTypeName'],
        pulumi.decodeString,
      ),
    );
  }
}
