// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_index_metadata_config_algorithm_config_tree_ah_config.dart';

class const AiIndexMetadataConfigAlgorithmConfig({
  /// Configuration options for using brute force search, which simply implements the
  /// standard linear search in the database for each query.
  final pulumi.Input<Map<String, dynamic>?>? bruteForceConfig,

  /// Configuration options for using the tree-AH algorithm (Shallow tree + Asymmetric Hashing).
  /// Please refer to this paper for more details: https://arxiv.org/abs/1908.10396
  /// Structure is documented below.
  final pulumi.Input<AiIndexMetadataConfigAlgorithmConfigTreeAhConfig?>?
  treeAhConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bruteForceConfig': ?bruteForceConfig,
      'treeAhConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiIndexMetadataConfigAlgorithmConfigTreeAhConfig,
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
      treeAhConfig: pulumi.decodeOptionalObjectInput(
        map['treeAhConfig'],
        AiIndexMetadataConfigAlgorithmConfigTreeAhConfig.fromMap,
      ),
    );
  }
}
