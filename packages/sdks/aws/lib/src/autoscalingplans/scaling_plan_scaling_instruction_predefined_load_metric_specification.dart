// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScalingPlanScalingInstructionPredefinedLoadMetricSpecification({
  /// Metric type. Valid values: `ALBTargetGroupRequestCount`, `ASGTotalCPUUtilization`, `ASGTotalNetworkIn`, `ASGTotalNetworkOut`.
  required final pulumi.Input<String> predefinedLoadMetricType,

  /// Identifies the resource associated with the metric type.
  final pulumi.Input<String?>? resourceLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedLoadMetricType': predefinedLoadMetricType,
      'resourceLabel': ?resourceLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedLoadMetricType: pulumi.decodeInput(
        map['predefinedLoadMetricType'],
        pulumi.decodeString,
      ),
      resourceLabel: pulumi.decodeOptionalInput(
        map['resourceLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
