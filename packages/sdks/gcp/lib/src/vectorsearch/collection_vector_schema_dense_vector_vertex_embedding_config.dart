// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollectionVectorSchemaDenseVectorVertexEmbeddingConfig({
  /// Required: ID of the embedding model to use. See
  /// https://cloud.google.com/vertex-ai/generative-ai/docs/learn/models#embeddings-models
  /// for the list of supported models.
  required final pulumi.Input<String> modelId,

  /// Possible values:
  /// RETRIEVAL_QUERY
  /// RETRIEVAL_DOCUMENT
  /// SEMANTIC_SIMILARITY
  /// CLASSIFICATION
  /// CLUSTERING
  /// QUESTION_ANSWERING
  /// FACT_VERIFICATION
  /// CODE_RETRIEVAL_QUERY
  required final pulumi.Input<String> taskType,

  /// Required: Text template for the input to the model. The template must
  /// contain one or more references to fields in the DataObject, e.g.:
  /// "Movie Title: {title} ---- Movie Plot: {plot}".
  required final pulumi.Input<String> textTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelId': modelId,
      'taskType': taskType,
      'textTemplate': textTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
      textTemplate: pulumi.decodeInput(
        map['textTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
