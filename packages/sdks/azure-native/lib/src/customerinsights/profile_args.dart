// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_types.dart';
import 'property_definition.dart';
import 'strong_id.dart';

/// {@template pulumi_customerinsights_profile_args_doc}
/// The set of arguments for Profile.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_profile_args_doc}
class const ProfileArgs({
  /// The api entity set name. This becomes the odata entity set name for the entity Type being referred in this object.
  final pulumi.Input<String?>? apiEntitySetName,

  /// The attributes for the Type.
  final pulumi.Input<Map<String, List<String>>?>? attributes,

  /// Localized descriptions for the property.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display names for the property.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// Type of entity.
  final pulumi.Input<EntityTypes?>? entityType,

  /// The properties of the Profile.
  final pulumi.Input<List<PropertyDefinition>?>? fields,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The instance count.
  final pulumi.Input<int?>? instancesCount,

  /// Large Image associated with the Property or EntityType.
  final pulumi.Input<String?>? largeImage,

  /// Any custom localized attributes for the Type.
  final pulumi.Input<Map<String, Map<String, String>>?>? localizedAttributes,

  /// Medium Image associated with the Property or EntityType.
  final pulumi.Input<String?>? mediumImage,

  /// The name of the profile.
  final pulumi.Input<String?>? profileName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The schema org link. This helps ACI identify and suggest semantic models.
  final pulumi.Input<String?>? schemaItemTypeLink,

  /// Small Image associated with the Property or EntityType.
  final pulumi.Input<String?>? smallImage,

  /// The strong IDs.
  final pulumi.Input<List<StrongId>?>? strongIds,

  /// The timestamp property name. Represents the time when the interaction or profile update happened.
  final pulumi.Input<String?>? timestampFieldName,

  /// The name of the entity.
  final pulumi.Input<String?>? typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEntitySetName': ?apiEntitySetName,
      'attributes': ?attributes,
      'description': ?description,
      'displayName': ?displayName,
      'entityType': ?pulumi.Input.mapOptionalInputValue<EntityTypes, String>(
        entityType,
        (value) => value.wireValue,
      ),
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
      'instancesCount': ?instancesCount,
      'largeImage': ?largeImage,
      'localizedAttributes': ?localizedAttributes,
      'mediumImage': ?mediumImage,
      'profileName': ?profileName,
      'resourceGroupName': resourceGroupName,
      'schemaItemTypeLink': ?schemaItemTypeLink,
      'smallImage': ?smallImage,
      'strongIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<StrongId>,
            List<Map<String, dynamic>>
          >(
            strongIds,
            (value) => pulumi.Input.encodeList<StrongId, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'timestampFieldName': ?timestampFieldName,
      'typeName': ?typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEntitySetName: pulumi.decodeOptionalInput(
        map['apiEntitySetName'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entityType: pulumi.decodeEnumOptionalInput(
        map['entityType'],
        EntityTypes.fromValue,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, PropertyDefinition.fromMap),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      instancesCount: pulumi.decodeOptionalInput(
        map['instancesCount'],
        pulumi.decodeInt,
      ),
      largeImage: pulumi.decodeOptionalInput(
        map['largeImage'],
        pulumi.decodeString,
      ),
      localizedAttributes: pulumi.decodeOptionalInput(
        map['localizedAttributes'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      mediumImage: pulumi.decodeOptionalInput(
        map['mediumImage'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaItemTypeLink: pulumi.decodeOptionalInput(
        map['schemaItemTypeLink'],
        pulumi.decodeString,
      ),
      smallImage: pulumi.decodeOptionalInput(
        map['smallImage'],
        pulumi.decodeString,
      ),
      strongIds: pulumi.decodeOptionalInput(
        map['strongIds'],
        (value) => pulumi.decodeObjectList(value, StrongId.fromMap),
      ),
      timestampFieldName: pulumi.decodeOptionalInput(
        map['timestampFieldName'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
    );
  }
}
