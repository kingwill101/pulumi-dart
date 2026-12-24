// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobInferenceConfigModelPrecomputedInferenceSource({
  /// Label that identifies the precomputed inference source.
  required final pulumi.Input<String> inferenceSourceIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceSourceIdentifier': inferenceSourceIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceSourceIdentifier: pulumi.decodeInput(
        map['inferenceSourceIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
