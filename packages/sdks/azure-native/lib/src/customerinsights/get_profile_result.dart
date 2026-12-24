// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'property_definition_response.dart';
import 'strong_id_response.dart';

/// Result data returned by getProfile.
class const GetProfileResult({
  /// The api entity set name. This becomes the odata entity set name for the entity Type being referred in this object.
  final String? apiEntitySetName,

  /// The attributes for the Type.
  final Map<String, List<String>>? attributes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Localized descriptions for the property.
  final Map<String, String>? description,

  /// Localized display names for the property.
  final Map<String, String>? displayName,

  /// Type of entity.
  final String? entityType,

  /// The properties of the Profile.
  final List<PropertyDefinitionResponse>? fields,

  /// Resource ID.
  final String? id,

  /// The instance count.
  final int? instancesCount,

  /// Large Image associated with the Property or EntityType.
  final String? largeImage,

  /// The last changed time for the type definition.
  final String? lastChangedUtc,

  /// Any custom localized attributes for the Type.
  final Map<String, Map<String, String>>? localizedAttributes,

  /// Medium Image associated with the Property or EntityType.
  final String? mediumImage,

  /// Resource name.
  final String? name,

  /// Provisioning state.
  final String? provisioningState,

  /// The schema org link. This helps ACI identify and suggest semantic models.
  final String? schemaItemTypeLink,

  /// Small Image associated with the Property or EntityType.
  final String? smallImage,

  /// The strong IDs.
  final List<StrongIdResponse>? strongIds,

  /// The hub name.
  final String? tenantId,

  /// The timestamp property name. Represents the time when the interaction or profile update happened.
  final String? timestampFieldName,

  /// Resource type.
  final String? type,

  /// The name of the entity.
  final String? typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEntitySetName': ?apiEntitySetName,
      'attributes': ?attributes,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'entityType': ?entityType,
      'fields': ?switch (fields) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PropertyDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instancesCount': ?instancesCount,
      'largeImage': ?largeImage,
      'lastChangedUtc': ?lastChangedUtc,
      'localizedAttributes': ?localizedAttributes,
      'mediumImage': ?mediumImage,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'schemaItemTypeLink': ?schemaItemTypeLink,
      'smallImage': ?smallImage,
      'strongIds': ?switch (strongIds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StrongIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tenantId': ?tenantId,
      'timestampFieldName': ?timestampFieldName,
      'type': ?type,
      'typeName': ?typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEntitySetName: pulumi.decodeOptional(
        map['apiEntitySetName'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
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
      entityType: pulumi.decodeOptional(map['entityType'], pulumi.decodeString),
      fields: pulumi.decodeOptional(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, PropertyDefinitionResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instancesCount: pulumi.decodeOptional(
        map['instancesCount'],
        pulumi.decodeInt,
      ),
      largeImage: pulumi.decodeOptional(map['largeImage'], pulumi.decodeString),
      lastChangedUtc: pulumi.decodeOptional(
        map['lastChangedUtc'],
        pulumi.decodeString,
      ),
      localizedAttributes: pulumi.decodeOptional(
        map['localizedAttributes'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      mediumImage: pulumi.decodeOptional(
        map['mediumImage'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaItemTypeLink: pulumi.decodeOptional(
        map['schemaItemTypeLink'],
        pulumi.decodeString,
      ),
      smallImage: pulumi.decodeOptional(map['smallImage'], pulumi.decodeString),
      strongIds: pulumi.decodeOptional(
        map['strongIds'],
        (value) => pulumi.decodeObjectList(value, StrongIdResponse.fromMap),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      timestampFieldName: pulumi.decodeOptional(
        map['timestampFieldName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeName: pulumi.decodeOptional(map['typeName'], pulumi.decodeString),
    );
  }
}
