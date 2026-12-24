// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiOnlineEvaluatorConfigRandomSampling({
  /// The percentage of traces to sample for evaluation. Must be an
  /// integer between 1 and 100.
  required final pulumi.Input<int> percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'percentage': percentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeInt),
    );
  }
}
