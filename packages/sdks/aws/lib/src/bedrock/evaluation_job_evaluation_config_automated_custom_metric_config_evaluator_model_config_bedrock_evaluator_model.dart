// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfigBedrockEvaluatorModel({
  /// Identifier of the Amazon Bedrock model, or inference profile, used to compute the metrics.
  required final pulumi.Input<String> modelIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'modelIdentifier': modelIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelIdentifier: pulumi.decodeInput(
        map['modelIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
