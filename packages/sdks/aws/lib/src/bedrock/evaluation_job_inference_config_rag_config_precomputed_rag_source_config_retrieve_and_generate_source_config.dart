// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig({
  /// Label that identifies the precomputed RAG source.
  required final pulumi.Input<String> ragSourceIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ragSourceIdentifier': ragSourceIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ragSourceIdentifier: pulumi.decodeInput(
        map['ragSourceIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
