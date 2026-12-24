// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SearchEngineKnowledgeGraphConfigFeatureConfig({
  /// Whether to disable the private KG auto complete for the engine.
  final pulumi.Input<bool?>? disablePrivateKgAutoComplete,

  /// Whether to disable the private KG enrichment for the engine.
  final pulumi.Input<bool?>? disablePrivateKgEnrichment,

  /// Whether to disable the private KG for query UI chips.
  final pulumi.Input<bool?>? disablePrivateKgQueryUiChips,

  /// Whether to disable the private KG query understanding for the engine.
  final pulumi.Input<bool?>? disablePrivateKgQueryUnderstanding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disablePrivateKgAutoComplete': ?disablePrivateKgAutoComplete,
      'disablePrivateKgEnrichment': ?disablePrivateKgEnrichment,
      'disablePrivateKgQueryUiChips': ?disablePrivateKgQueryUiChips,
      'disablePrivateKgQueryUnderstanding': ?disablePrivateKgQueryUnderstanding,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disablePrivateKgAutoComplete: pulumi.decodeOptionalInput(
        map['disablePrivateKgAutoComplete'],
        pulumi.decodeBool,
      ),
      disablePrivateKgEnrichment: pulumi.decodeOptionalInput(
        map['disablePrivateKgEnrichment'],
        pulumi.decodeBool,
      ),
      disablePrivateKgQueryUiChips: pulumi.decodeOptionalInput(
        map['disablePrivateKgQueryUiChips'],
        pulumi.decodeBool,
      ),
      disablePrivateKgQueryUnderstanding: pulumi.decodeOptionalInput(
        map['disablePrivateKgQueryUnderstanding'],
        pulumi.decodeBool,
      ),
    );
  }
}
