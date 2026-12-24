// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_entity_type_entity_response.dart';

/// Result data returned by getEntityType.
class const GetEntityTypeDialogflowV2beta1Result({
  /// Optional. Indicates whether the entity type can be automatically expanded.
  final String? autoExpansionMode,

  /// The name of the entity type.
  final String? displayName,

  /// Optional. Enables fuzzy entity extraction during classification.
  final bool? enableFuzzyExtraction,

  /// Optional. The collection of entity entries associated with the entity type.
  final List<GoogleCloudDialogflowV2beta1EntityTypeEntityResponse>? entities,

  /// Indicates the kind of entity type.
  final String? kind,

  /// The unique identifier of the entity type. Required for EntityTypes.UpdateEntityType and EntityTypes.BatchUpdateEntityTypes methods. Supported formats: - `projects//agent/entityTypes/` - `projects//locations//agent/entityTypes/`
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoExpansionMode': ?autoExpansionMode,
      'displayName': ?displayName,
      'enableFuzzyExtraction': ?enableFuzzyExtraction,
      'entities': ?switch (entities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1EntityTypeEntityResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoExpansionMode: pulumi.decodeOptional(
        map['autoExpansionMode'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableFuzzyExtraction: pulumi.decodeOptional(
        map['enableFuzzyExtraction'],
        pulumi.decodeBool,
      ),
      entities: pulumi.decodeOptional(
        map['entities'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1EntityTypeEntityResponse.fromMap,
        ),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
