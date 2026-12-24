// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagCorpusVectorDbConfigPinecone({
  /// Pinecone index name. This value cannot be changed after it's set.
  required final pulumi.Input<String> indexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'indexName': indexName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
    );
  }
}
