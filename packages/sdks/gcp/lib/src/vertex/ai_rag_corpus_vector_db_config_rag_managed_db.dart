// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_corpus_vector_db_config_rag_managed_db_ann.dart';

class const AiRagCorpusVectorDbConfigRagManagedDb({
  /// Performs an ANN search on RagCorpus.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigRagManagedDbAnn?>? ann,

  /// Performs a KNN search on RagCorpus. This is the default choice if not specified.
  final pulumi.Input<Map<String, dynamic>?>? knn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ann':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigRagManagedDbAnn,
            Map<String, dynamic>
          >(ann, (value) => value.toMap()),
      'knn': ?knn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ann: pulumi.decodeOptionalObjectInput(
        map['ann'],
        AiRagCorpusVectorDbConfigRagManagedDbAnn.fromMap,
      ),
      knn: pulumi.decodeOptionalInput(
        map['knn'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
