// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Autoscaling config for connector deployment system metrics.
class const HPAConfigResponse({
  /// Percent CPU utilization where HPA triggers autoscaling.
  required final pulumi.Input<String> cpuUtilizationThreshold,

  /// Percent Memory utilization where HPA triggers autoscaling.
  required final pulumi.Input<String> memoryUtilizationThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuUtilizationThreshold': cpuUtilizationThreshold,
      'memoryUtilizationThreshold': memoryUtilizationThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuUtilizationThreshold: pulumi.decodeInput(
        map['cpuUtilizationThreshold'],
        pulumi.decodeString,
      ),
      memoryUtilizationThreshold: pulumi.decodeInput(
        map['memoryUtilizationThreshold'],
        pulumi.decodeString,
      ),
    );
  }
}
