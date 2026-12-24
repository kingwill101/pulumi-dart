// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOnlineEvaluationConfigRuleSamplingConfig({
  /// Percentage of agent traces to sample for evaluation, from 0.01 to 100.
  required final pulumi.Input<double> samplingPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'samplingPercentage': samplingPercentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      samplingPercentage: pulumi.decodeInput(
        map['samplingPercentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
