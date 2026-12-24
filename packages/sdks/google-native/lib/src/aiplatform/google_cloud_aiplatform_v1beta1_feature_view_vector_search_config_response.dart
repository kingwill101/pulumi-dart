// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_view_vector_search_config_tree_ahconfig_response.dart';

/// Configuration for vector search.
class const GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigResponse({
  /// Optional. Configuration options for using brute force search, which simply implements the standard linear search in the database for each query. It is primarily meant for benchmarking and to generate the ground truth for approximate search.
  required final pulumi.Input<Map<String, dynamic>> bruteForceConfig,

  /// Optional. Column of crowding. This column contains crowding attribute which is a constraint on a neighbor list produced by nearest neighbor search requiring that no more than some value k' of the k neighbors returned have the same value of crowding_attribute.
  required final pulumi.Input<String> crowdingColumn,

  /// Optional. The distance measure used in nearest neighbor search.
  required final pulumi.Input<String> distanceMeasureType,

  /// Optional. Column of embedding. This column contains the source data to create index for vector search. embedding_column must be set when using vector search.
  required final pulumi.Input<String> embeddingColumn,

  /// Optional. The number of dimensions of the input embedding.
  required final pulumi.Input<int> embeddingDimension,

  /// Optional. Columns of features that're used to filter vector search results.
  required final pulumi.Input<List<String>> filterColumns,

  /// Optional. Configuration options for the tree-AH algorithm (Shallow tree + Asymmetric Hashing). Please refer to this paper for more details: https://arxiv.org/abs/1908.10396
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfigResponse
  >
  treeAhConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bruteForceConfig': bruteForceConfig,
      'crowdingColumn': crowdingColumn,
      'distanceMeasureType': distanceMeasureType,
      'embeddingColumn': embeddingColumn,
      'embeddingDimension': embeddingDimension,
      'filterColumns': filterColumns,
      'treeAhConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfigResponse,
            Map<String, dynamic>
          >(treeAhConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bruteForceConfig: pulumi.decodeInput(
        map['bruteForceConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      crowdingColumn: pulumi.decodeInput(
        map['crowdingColumn'],
        pulumi.decodeString,
      ),
      distanceMeasureType: pulumi.decodeInput(
        map['distanceMeasureType'],
        pulumi.decodeString,
      ),
      embeddingColumn: pulumi.decodeInput(
        map['embeddingColumn'],
        pulumi.decodeString,
      ),
      embeddingDimension: pulumi.decodeInput(
        map['embeddingDimension'],
        pulumi.decodeInt,
      ),
      filterColumns: pulumi.decodeInput(
        map['filterColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      treeAhConfig: pulumi.decodeObjectInput(
        map['treeAhConfig'],
        GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfigResponse
            .fromMap,
      ),
    );
  }
}
