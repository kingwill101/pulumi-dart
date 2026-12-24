// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagCorpusVertexAiSearchConfig({
  /// Vertex AI Search Serving Config resource full name. For example,
  /// projects/{project}/locations/{location}/collections/{collection}/engines/{engine}/servingConfigs/{serving_config}
  /// or
  /// projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/servingConfigs/{serving_config}.
  required final pulumi.Input<String> servingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'servingConfig': servingConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      servingConfig: pulumi.decodeInput(
        map['servingConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
