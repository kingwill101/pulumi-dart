// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vector_embedding_response.dart';

/// Cosmos DB Vector Embedding Policy
class const VectorEmbeddingPolicyResponse({
  /// List of vector embeddings
  final pulumi.Input<List<VectorEmbeddingResponse>?>? vectorEmbeddings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vectorEmbeddings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VectorEmbeddingResponse>,
            List<Map<String, dynamic>>
          >(
            vectorEmbeddings,
            (value) =>
                pulumi.Input.encodeList<
                  VectorEmbeddingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vectorEmbeddings: pulumi.decodeOptionalInput(
        map['vectorEmbeddings'],
        (value) =>
            pulumi.decodeObjectList(value, VectorEmbeddingResponse.fromMap),
      ),
    );
  }
}
