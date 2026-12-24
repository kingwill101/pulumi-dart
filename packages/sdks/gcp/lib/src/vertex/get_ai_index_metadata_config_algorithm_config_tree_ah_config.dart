// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiIndexMetadataConfigAlgorithmConfigTreeAhConfig({
  /// The default fraction of leaf nodes that any query may be searched. Must be in
  /// range 0.0-1.0, exclusive. The default value is 0.05 if not set.
  /// This value can only be set when creating the index.
  required final pulumi.Input<double> fractionLeafNodesToSearch,

  /// Number of embeddings on each leaf node. The default value is 1000 if not set.
  required final pulumi.Input<int> leafNodeEmbeddingCount,

  /// The default percentage of leaf nodes that any query may be searched. Must be in
  /// range 1-100, inclusive. The default value is 10 (means 10%) if not set.
  required final pulumi.Input<int> leafNodesToSearchPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fractionLeafNodesToSearch': fractionLeafNodesToSearch,
      'leafNodeEmbeddingCount': leafNodeEmbeddingCount,
      'leafNodesToSearchPercent': leafNodesToSearchPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fractionLeafNodesToSearch: pulumi.decodeInput(
        map['fractionLeafNodesToSearch'],
        pulumi.decodeNumber,
      ),
      leafNodeEmbeddingCount: pulumi.decodeInput(
        map['leafNodeEmbeddingCount'],
        pulumi.decodeInt,
      ),
      leafNodesToSearchPercent: pulumi.decodeInput(
        map['leafNodesToSearchPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
