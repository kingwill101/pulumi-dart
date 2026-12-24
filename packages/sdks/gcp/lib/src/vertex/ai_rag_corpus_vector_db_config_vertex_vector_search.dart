// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagCorpusVectorDbConfigVertexVectorSearch({
  /// The resource name of the Index.
  /// Format: projects/{project}/locations/{location}/indexes/{index}
  required final pulumi.Input<String> index,

  /// The resource name of the Index Endpoint.
  /// Format: projects/{project}/locations/{location}/indexEndpoints/{index_endpoint}
  required final pulumi.Input<String> indexEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'index': index, 'indexEndpoint': indexEndpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      index: pulumi.decodeInput(map['index'], pulumi.decodeString),
      indexEndpoint: pulumi.decodeInput(
        map['indexEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
