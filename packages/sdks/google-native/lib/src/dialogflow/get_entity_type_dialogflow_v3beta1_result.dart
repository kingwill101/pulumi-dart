// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_entity_type_entity_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_entity_type_excluded_phrase_response.dart';

/// Result data returned by getEntityType.
class const GetEntityTypeDialogflowV3beta1Result({
  /// Indicates whether the entity type can be automatically expanded.
  final String? autoExpansionMode,

  /// The human-readable name of the entity type, unique within the agent.
  final String? displayName,

  /// Enables fuzzy entity extraction during classification.
  final bool? enableFuzzyExtraction,

  /// The collection of entity entries associated with the entity type.
  final List<GoogleCloudDialogflowCxV3beta1EntityTypeEntityResponse>? entities,

  /// Collection of exceptional words and phrases that shouldn't be matched. For example, if you have a size entity type with entry `giant`(an adjective), you might consider adding `giants`(a noun) as an exclusion. If the kind of entity type is `KIND_MAP`, then the phrases specified by entities and excluded phrases should be mutually exclusive.
  final List<GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhraseResponse>?
  excludedPhrases,

  /// Indicates the kind of entity type.
  final String? kind,

  /// The unique identifier of the entity type. Required for EntityTypes.UpdateEntityType. Format: `projects//locations//agents//entityTypes/`.
  final String? name,

  /// Indicates whether parameters of the entity type should be redacted in log. If redaction is enabled, page parameters and intent parameters referring to the entity type will be replaced by parameter name during logging.
  final bool? redact,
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
            GoogleCloudDialogflowCxV3beta1EntityTypeEntityResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'excludedPhrases': ?switch (excludedPhrases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhraseResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'name': ?name,
      'redact': ?redact,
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
          GoogleCloudDialogflowCxV3beta1EntityTypeEntityResponse.fromMap,
        ),
      ),
      excludedPhrases: pulumi.decodeOptional(
        map['excludedPhrases'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhraseResponse
              .fromMap,
        ),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      redact: pulumi.decodeOptional(map['redact'], pulumi.decodeBool),
    );
  }
}
