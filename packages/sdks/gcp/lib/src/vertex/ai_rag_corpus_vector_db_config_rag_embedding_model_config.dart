// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_corpus_vector_db_config_rag_embedding_model_config_vertex_prediction_endpoint.dart';

class const AiRagCorpusVectorDbConfigRagEmbeddingModelConfig({
  /// The Vertex AI Prediction Endpoint used for dense vector search.
  /// Structure is documented below.
  final pulumi.Input<
    AiRagCorpusVectorDbConfigRagEmbeddingModelConfigVertexPredictionEndpoint?
  >?
  vertexPredictionEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vertexPredictionEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigRagEmbeddingModelConfigVertexPredictionEndpoint,
            Map<String, dynamic>
          >(vertexPredictionEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vertexPredictionEndpoint: pulumi.decodeOptionalObjectInput(
        map['vertexPredictionEndpoint'],
        AiRagCorpusVectorDbConfigRagEmbeddingModelConfigVertexPredictionEndpoint
            .fromMap,
      ),
    );
  }
}
