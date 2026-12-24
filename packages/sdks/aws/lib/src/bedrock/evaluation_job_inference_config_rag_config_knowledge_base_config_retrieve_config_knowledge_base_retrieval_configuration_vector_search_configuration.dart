// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveConfigKnowledgeBaseRetrievalConfigurationVectorSearchConfiguration({
  /// Number of text chunks to retrieve.
  final pulumi.Input<int?>? numberOfResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'numberOfResults': ?numberOfResults};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numberOfResults: pulumi.decodeOptionalInput(
        map['numberOfResults'],
        pulumi.decodeInt,
      ),
    );
  }
}
