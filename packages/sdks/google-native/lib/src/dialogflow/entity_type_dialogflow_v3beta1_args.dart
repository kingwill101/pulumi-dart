// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_type_auto_expansion_mode_dialogflow_v3beta1.dart';
import 'entity_type_kind_dialogflow_v3beta1.dart';
import 'google_cloud_dialogflow_cx_v3beta1_entity_type_entity.dart';
import 'google_cloud_dialogflow_cx_v3beta1_entity_type_excluded_phrase.dart';

/// {@template pulumi_dialogflow_v3beta1_entity_type_dialogflow_v3beta1_args_doc}
/// The set of arguments for EntityType.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_entity_type_dialogflow_v3beta1_args_doc}
class const EntityTypeDialogflowV3beta1Args({
  required final pulumi.Input<String> agentId,

  /// Indicates whether the entity type can be automatically expanded.
  final pulumi.Input<EntityTypeAutoExpansionModeDialogflowV3beta1?>?
  autoExpansionMode,

  /// The human-readable name of the entity type, unique within the agent.
  required final pulumi.Input<String> displayName,

  /// Enables fuzzy entity extraction during classification.
  final pulumi.Input<bool?>? enableFuzzyExtraction,

  /// The collection of entity entries associated with the entity type.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3beta1EntityTypeEntity>?>?
  entities,

  /// Collection of exceptional words and phrases that shouldn't be matched. For example, if you have a size entity type with entry `giant`(an adjective), you might consider adding `giants`(a noun) as an exclusion. If the kind of entity type is `KIND_MAP`, then the phrases specified by entities and excluded phrases should be mutually exclusive.
  final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhrase>?
  >?
  excludedPhrases,

  /// Indicates the kind of entity type.
  required final pulumi.Input<EntityTypeKindDialogflowV3beta1> kind,

  /// The language of the following fields in `entity_type`: * `EntityType.entities.value` * `EntityType.entities.synonyms` * `EntityType.excluded_phrases.value` If not specified, the agent's default language is used. [Many languages](https://cloud.google.com/dialogflow/cx/docs/reference/language) are supported. Note: languages must be enabled in the agent before they can be used.
  final pulumi.Input<String?>? languageCode,
  final pulumi.Input<String?>? location,

  /// The unique identifier of the entity type. Required for EntityTypes.UpdateEntityType. Format: `projects//locations//agents//entityTypes/`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Indicates whether parameters of the entity type should be redacted in log. If redaction is enabled, page parameters and intent parameters referring to the entity type will be replaced by parameter name during logging.
  final pulumi.Input<bool?>? redact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'autoExpansionMode':
          ?pulumi.Input.mapOptionalInputValue<
            EntityTypeAutoExpansionModeDialogflowV3beta1,
            String
          >(autoExpansionMode, (value) => value.wireValue),
      'displayName': displayName,
      'enableFuzzyExtraction': ?enableFuzzyExtraction,
      'entities':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1EntityTypeEntity>,
            List<Map<String, dynamic>>
          >(
            entities,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1EntityTypeEntity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedPhrases':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhrase>,
            List<Map<String, dynamic>>
          >(
            excludedPhrases,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhrase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind':
          pulumi.Input.mapInputValue<EntityTypeKindDialogflowV3beta1, String>(
            kind,
            (value) => value.wireValue,
          ),
      'languageCode': ?languageCode,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'redact': ?redact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      autoExpansionMode: pulumi.decodeEnumOptionalInput(
        map['autoExpansionMode'],
        EntityTypeAutoExpansionModeDialogflowV3beta1.fromValue,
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
          GoogleCloudDialogflowCxV3beta1EntityTypeEntity.fromMap,
        ),
      ),
      excludedPhrases: pulumi.decodeOptionalInput(
        map['excludedPhrases'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhrase.fromMap,
        ),
      ),
      kind: pulumi.decodeEnumInput(
        map['kind'],
        EntityTypeKindDialogflowV3beta1.fromValue,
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
      redact: pulumi.decodeOptionalInput(map['redact'], pulumi.decodeBool),
    );
  }
}
