// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagCorpusVectorDbConfigRagEmbeddingModelConfigVertexPredictionEndpoint({
  /// Required. The endpoint resource name. Format:
  /// projects/{project}/locations/{location}/publishers/{publisher}/models/{model}
  /// or projects/{project}/locations/{location}/endpoints/{endpoint}.
  required final pulumi.Input<String> endpoint,

  /// (Output)
  /// Output only. The resource name of the model that is deployed on the endpoint.
  final pulumi.Input<String?>? model,

  /// (Output)
  /// Output only. Version ID of the model that is deployed on the endpoint.
  final pulumi.Input<String?>? modelVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'model': ?model,
      'modelVersionId': ?modelVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      modelVersionId: pulumi.decodeOptionalInput(
        map['modelVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
