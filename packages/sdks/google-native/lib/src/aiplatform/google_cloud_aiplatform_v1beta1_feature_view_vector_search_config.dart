// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_view_vector_search_config_distance_measure_type.dart';
import 'google_cloud_aiplatform_v1beta1_feature_view_vector_search_config_tree_ahconfig.dart';

/// Configuration for vector search.
class const GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfig({
  /// Optional. Configuration options for using brute force search, which simply implements the standard linear search in the database for each query. It is primarily meant for benchmarking and to generate the ground truth for approximate search.
  final pulumi.Input<Map<String, dynamic>?>? bruteForceConfig,

  /// Optional. Column of crowding. This column contains crowding attribute which is a constraint on a neighbor list produced by nearest neighbor search requiring that no more than some value k' of the k neighbors returned have the same value of crowding_attribute.
  final pulumi.Input<String?>? crowdingColumn,

  /// Optional. The distance measure used in nearest neighbor search.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigDistanceMeasureType?
  >?
  distanceMeasureType,

  /// Optional. Column of embedding. This column contains the source data to create index for vector search. embedding_column must be set when using vector search.
  final pulumi.Input<String?>? embeddingColumn,

  /// Optional. The number of dimensions of the input embedding.
  final pulumi.Input<int?>? embeddingDimension,

  /// Optional. Columns of features that're used to filter vector search results.
  final pulumi.Input<List<String>?>? filterColumns,

  /// Optional. Configuration options for the tree-AH algorithm (Shallow tree + Asymmetric Hashing). Please refer to this paper for more details: https://arxiv.org/abs/1908.10396
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfig?
  >?
  treeAhConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bruteForceConfig': ?bruteForceConfig,
      'crowdingColumn': ?crowdingColumn,
      'distanceMeasureType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigDistanceMeasureType,
            String
          >(distanceMeasureType, (value) => value.wireValue),
      'embeddingColumn': ?embeddingColumn,
      'embeddingDimension': ?embeddingDimension,
      'filterColumns': ?filterColumns,
      'treeAhConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfig,
            Map<String, dynamic>
          >(treeAhConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bruteForceConfig: pulumi.decodeOptionalInput(
        map['bruteForceConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      crowdingColumn: pulumi.decodeOptionalInput(
        map['crowdingColumn'],
        pulumi.decodeString,
      ),
      distanceMeasureType: pulumi.decodeEnumOptionalInput(
        map['distanceMeasureType'],
        GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigDistanceMeasureType
            .fromValue,
      ),
      embeddingColumn: pulumi.decodeOptionalInput(
        map['embeddingColumn'],
        pulumi.decodeString,
      ),
      embeddingDimension: pulumi.decodeOptionalInput(
        map['embeddingDimension'],
        pulumi.decodeInt,
      ),
      filterColumns: pulumi.decodeOptionalInput(
        map['filterColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      treeAhConfig: pulumi.decodeOptionalObjectInput(
        map['treeAhConfig'],
        GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfig
            .fromMap,
      ),
    );
  }
}
