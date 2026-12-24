// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigTreeAHConfigResponse({
  /// Optional. Number of embeddings on each leaf node. The default value is 1000 if not set.
  required final pulumi.Input<String> leafNodeEmbeddingCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'leafNodeEmbeddingCount': leafNodeEmbeddingCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leafNodeEmbeddingCount: pulumi.decodeInput(
        map['leafNodeEmbeddingCount'],
        pulumi.decodeString,
      ),
    );
  }
}
