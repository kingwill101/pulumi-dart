// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_type_auto_expansion_mode_dialogflow_v2beta1.dart';
import 'entity_type_kind_dialogflow_v2beta1.dart';
import 'google_cloud_dialogflow_v2beta1_entity_type_entity.dart';

/// {@template pulumi_dialogflow_v2beta1_entity_type_dialogflow_v2beta1_args_doc}
/// The set of arguments for EntityType.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2beta1_entity_type_dialogflow_v2beta1_args_doc}
class const EntityTypeDialogflowV2beta1Args({
  /// Optional. Indicates whether the entity type can be automatically expanded.
  final pulumi.Input<EntityTypeAutoExpansionModeDialogflowV2beta1?>?
  autoExpansionMode,

  /// The name of the entity type.
  required final pulumi.Input<String> displayName,

  /// Optional. Enables fuzzy entity extraction during classification.
  final pulumi.Input<bool?>? enableFuzzyExtraction,

  /// Optional. The collection of entity entries associated with the entity type.
  final pulumi.Input<List<GoogleCloudDialogflowV2beta1EntityTypeEntity>?>?
  entities,

  /// Indicates the kind of entity type.
  required final pulumi.Input<EntityTypeKindDialogflowV2beta1> kind,

  /// Optional. The language used to access language-specific data. If not specified, the agent's default language is used. For more information, see [Multilingual intent and entity data](https://cloud.google.com/dialogflow/docs/agents-multilingual#intent-entity).
  final pulumi.Input<String?>? languageCode,
  final pulumi.Input<String?>? location,

  /// The unique identifier of the entity type. Required for EntityTypes.UpdateEntityType and EntityTypes.BatchUpdateEntityTypes methods. Supported formats: - `projects//agent/entityTypes/` - `projects//locations//agent/entityTypes/`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoExpansionMode':
          ?pulumi.Input.mapOptionalInputValue<
            EntityTypeAutoExpansionModeDialogflowV2beta1,
            String
          >(autoExpansionMode, (value) => value.wireValue),
      'displayName': displayName,
      'enableFuzzyExtraction': ?enableFuzzyExtraction,
      'entities':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowV2beta1EntityTypeEntity>,
            List<Map<String, dynamic>>
          >(
            entities,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1EntityTypeEntity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind':
          pulumi.Input.mapInputValue<EntityTypeKindDialogflowV2beta1, String>(
            kind,
            (value) => value.wireValue,
          ),
      'languageCode': ?languageCode,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoExpansionMode: pulumi.decodeEnumOptionalInput(
        map['autoExpansionMode'],
        EntityTypeAutoExpansionModeDialogflowV2beta1.fromValue,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableFuzzyExtraction: pulumi.decodeOptionalInput(
        map['enableFuzzyExtraction'],
        pulumi.decodeBool,
      ),
      entities: pulumi.decodeOptionalInput(
        map['entities'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1EntityTypeEntity.fromMap,
        ),
      ),
      kind: pulumi.decodeEnumInput(
        map['kind'],
        EntityTypeKindDialogflowV2beta1.fromValue,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
