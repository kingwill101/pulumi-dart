// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The metric specification that defines the target resource utilization (CPU utilization, accelerator's duty cycle, and so on) for calculating the desired replica count.
class const GoogleCloudAiplatformV1beta1AutoscalingMetricSpecResponse({
  /// The resource metric name. Supported metrics: * For Online Prediction: * `aiplatform.googleapis.com/prediction/online/accelerator/duty_cycle` * `aiplatform.googleapis.com/prediction/online/cpu/utilization`
  required final pulumi.Input<String> metricName,

  /// The target resource utilization in percentage (1% - 100%) for the given metric; once the real usage deviates from the target by a certain percentage, the machine replicas change. The default value is 60 (representing 60%) if not provided.
  required final pulumi.Input<int> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metricName': metricName, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeInt),
    );
  }
}
