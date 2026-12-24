// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'search_engine_knowledge_graph_config_feature_config.dart';

class const SearchEngineKnowledgeGraphConfig({
  /// Specify entity types to support.
  final pulumi.Input<List<String>?>? cloudKnowledgeGraphTypes,

  /// Whether to enable the Cloud Knowledge Graph for the engine.
  final pulumi.Input<bool?>? enableCloudKnowledgeGraph,

  /// Whether to enable the Private Knowledge Graph for the engine.
  final pulumi.Input<bool?>? enablePrivateKnowledgeGraph,

  /// Feature config for the Knowledge Graph.
  /// Structure is documented below.
  final pulumi.Input<SearchEngineKnowledgeGraphConfigFeatureConfig?>?
  featureConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudKnowledgeGraphTypes': ?cloudKnowledgeGraphTypes,
      'enableCloudKnowledgeGraph': ?enableCloudKnowledgeGraph,
      'enablePrivateKnowledgeGraph': ?enablePrivateKnowledgeGraph,
      'featureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SearchEngineKnowledgeGraphConfigFeatureConfig,
            Map<String, dynamic>
          >(featureConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudKnowledgeGraphTypes: pulumi.decodeOptionalInput(
        map['cloudKnowledgeGraphTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableCloudKnowledgeGraph: pulumi.decodeOptionalInput(
        map['enableCloudKnowledgeGraph'],
        pulumi.decodeBool,
      ),
      enablePrivateKnowledgeGraph: pulumi.decodeOptionalInput(
        map['enablePrivateKnowledgeGraph'],
        pulumi.decodeBool,
      ),
      featureConfig: pulumi.decodeOptionalObjectInput(
        map['featureConfig'],
        SearchEngineKnowledgeGraphConfigFeatureConfig.fromMap,
      ),
    );
  }
}
