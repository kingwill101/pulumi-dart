// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleCategorical({
  /// Description that explains what this categorical rating represents.
  required final pulumi.Input<String> definition,

  /// Label for this categorical rating option. Length 1–100.
  required final pulumi.Input<String> label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'definition': definition, 'label': label};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
    );
  }
}
