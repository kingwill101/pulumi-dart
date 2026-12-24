// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleNumerical({
  /// Description that explains what this numerical rating represents.
  required final pulumi.Input<String> definition,

  /// Label for this numerical rating option. Length 1–100.
  required final pulumi.Input<String> label,

  /// Numerical value for this rating option. Must be at least 0.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition': definition,
      'label': label,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
