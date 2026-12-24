// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collection_vector_schema_dense_vector_vertex_embedding_config.dart';

class const CollectionVectorSchemaDenseVector({
  /// Dimensionality of the vector field.
  final pulumi.Input<int?>? dimensions,

  /// Message describing the configuration for generating embeddings for a vector
  /// field using Vertex AI embeddings API.
  /// Structure is documented below.
  final pulumi.Input<CollectionVectorSchemaDenseVectorVertexEmbeddingConfig?>?
  vertexEmbeddingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions': ?dimensions,
      'vertexEmbeddingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CollectionVectorSchemaDenseVectorVertexEmbeddingConfig,
            Map<String, dynamic>
          >(vertexEmbeddingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        pulumi.decodeInt,
      ),
      vertexEmbeddingConfig: pulumi.decodeOptionalObjectInput(
        map['vertexEmbeddingConfig'],
        CollectionVectorSchemaDenseVectorVertexEmbeddingConfig.fromMap,
      ),
    );
  }
}
