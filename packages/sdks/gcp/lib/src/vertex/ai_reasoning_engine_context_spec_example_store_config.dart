// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_example_store_config_similarity_search_config.dart';

class const AiReasoningEngineContextSpecExampleStoreConfig({
  /// Optional. Configuration for how to perform similarity search on examples.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecExampleStoreConfigSimilaritySearchConfig?
  >?
  similaritySearchConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'similaritySearchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecExampleStoreConfigSimilaritySearchConfig,
            Map<String, dynamic>
          >(similaritySearchConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      similaritySearchConfig: pulumi.decodeOptionalObjectInput(
        map['similaritySearchConfig'],
        AiReasoningEngineContextSpecExampleStoreConfigSimilaritySearchConfig
            .fromMap,
      ),
    );
  }
}
