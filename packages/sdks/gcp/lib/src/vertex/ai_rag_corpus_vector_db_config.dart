// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_corpus_vector_db_config_api_auth.dart';
import 'ai_rag_corpus_vector_db_config_pinecone.dart';
import 'ai_rag_corpus_vector_db_config_rag_embedding_model_config.dart';
import 'ai_rag_corpus_vector_db_config_rag_managed_db.dart';
import 'ai_rag_corpus_vector_db_config_vertex_vector_search.dart';

class const AiRagCorpusVectorDbConfig({
  /// Authentication config for the chosen Vector DB.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigApiAuth?>? apiAuth,

  /// The config for the Pinecone.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigPinecone?>? pinecone,

  /// Optional. Immutable. The embedding model config of the Vector DB.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigRagEmbeddingModelConfig?>?
  ragEmbeddingModelConfig,

  /// The config for the default RAG-managed Vector DB.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigRagManagedDb?>? ragManagedDb,

  /// The config for the Vertex Vector Search.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigVertexVectorSearch?>?
  vertexVectorSearch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiAuth':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigApiAuth,
            Map<String, dynamic>
          >(apiAuth, (value) => value.toMap()),
      'pinecone':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigPinecone,
            Map<String, dynamic>
          >(pinecone, (value) => value.toMap()),
      'ragEmbeddingModelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigRagEmbeddingModelConfig,
            Map<String, dynamic>
          >(ragEmbeddingModelConfig, (value) => value.toMap()),
      'ragManagedDb':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigRagManagedDb,
            Map<String, dynamic>
          >(ragManagedDb, (value) => value.toMap()),
      'vertexVectorSearch':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigVertexVectorSearch,
            Map<String, dynamic>
          >(vertexVectorSearch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiAuth: pulumi.decodeOptionalObjectInput(
        map['apiAuth'],
        AiRagCorpusVectorDbConfigApiAuth.fromMap,
      ),
      pinecone: pulumi.decodeOptionalObjectInput(
        map['pinecone'],
        AiRagCorpusVectorDbConfigPinecone.fromMap,
      ),
      ragEmbeddingModelConfig: pulumi.decodeOptionalObjectInput(
        map['ragEmbeddingModelConfig'],
        AiRagCorpusVectorDbConfigRagEmbeddingModelConfig.fromMap,
      ),
      ragManagedDb: pulumi.decodeOptionalObjectInput(
        map['ragManagedDb'],
        AiRagCorpusVectorDbConfigRagManagedDb.fromMap,
      ),
      vertexVectorSearch: pulumi.decodeOptionalObjectInput(
        map['vertexVectorSearch'],
        AiRagCorpusVectorDbConfigVertexVectorSearch.fromMap,
      ),
    );
  }
}
