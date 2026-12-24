// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the target parameters for a Slo baseline.
class const BaselineResponse({
  /// Specifies how evaluation is calculated, either based on calendar days or a rolling window.
  required final pulumi.Input<String> evaluationCalculationType,

  /// The time frame (in days) used for SLI evaluation.
  required final pulumi.Input<int> evaluationPeriodDays,

  /// The user-defined or Azure-defined target value used for comparison against the SLI value.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationCalculationType': evaluationCalculationType,
      'evaluationPeriodDays': evaluationPeriodDays,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationCalculationType: pulumi.decodeInput(
        map['evaluationCalculationType'],
        pulumi.decodeString,
      ),
      evaluationPeriodDays: pulumi.decodeInput(
        map['evaluationPeriodDays'],
        pulumi.decodeInt,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
