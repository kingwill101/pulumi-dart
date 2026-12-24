// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_index_metadata_config_algorithm_config_tree_ah_config.dart';

class const GetAiIndexMetadataConfigAlgorithmConfig({
  /// Configuration options for using brute force search, which simply implements the
  /// standard linear search in the database for each query.
  required final pulumi.Input<List<Map<String, dynamic>>> bruteForceConfigs,

  /// Configuration options for using the tree-AH algorithm (Shallow tree + Asymmetric Hashing).
  /// Please refer to this paper for more details: https://arxiv.org/abs/1908.10396
  required final pulumi.Input<
    List<GetAiIndexMetadataConfigAlgorithmConfigTreeAhConfig>
  >
  treeAhConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bruteForceConfigs': bruteForceConfigs,
      'treeAhConfigs':
          pulumi.Input.mapInputValue<
            List<GetAiIndexMetadataConfigAlgorithmConfigTreeAhConfig>,
            List<Map<String, dynamic>>
          >(
            treeAhConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiIndexMetadataConfigAlgorithmConfigTreeAhConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bruteForceConfigs: pulumi.decodeInput(
        map['bruteForceConfigs'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      treeAhConfigs: pulumi.decodeInput(
        map['treeAhConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiIndexMetadataConfigAlgorithmConfigTreeAhConfig.fromMap,
        ),
      ),
    );
  }
}
