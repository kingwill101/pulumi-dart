// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobInferenceConfigModelBedrockModelPerformanceConfig({
  /// Whether to use the latency-optimized or standard version of the model. Valid values: `standard`, `optimized`.
  final pulumi.Input<String?>? latency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'latency': ?latency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latency: pulumi.decodeOptionalInput(map['latency'], pulumi.decodeString),
    );
  }
}
