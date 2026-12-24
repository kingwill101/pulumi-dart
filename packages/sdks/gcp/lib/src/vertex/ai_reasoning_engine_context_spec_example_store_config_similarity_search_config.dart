// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecExampleStoreConfigSimilaritySearchConfig({
  /// Required. The Gemini model used to generate embeddings to lookup similar examples.
  required final pulumi.Input<String> embeddingModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'embeddingModel': embeddingModel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      embeddingModel: pulumi.decodeInput(
        map['embeddingModel'],
        pulumi.decodeString,
      ),
    );
  }
}
