// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vector_embedding.dart';

/// Cosmos DB Vector Embedding Policy
class const VectorEmbeddingPolicy({
  /// List of vector embeddings
  final pulumi.Input<List<VectorEmbedding>?>? vectorEmbeddings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vectorEmbeddings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VectorEmbedding>,
            List<Map<String, dynamic>>
          >(
            vectorEmbeddings,
            (value) =>
                pulumi.Input.encodeList<VectorEmbedding, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vectorEmbeddings: pulumi.decodeOptionalInput(
        map['vectorEmbeddings'],
        (value) => pulumi.decodeObjectList(value, VectorEmbedding.fromMap),
      ),
    );
  }
}
