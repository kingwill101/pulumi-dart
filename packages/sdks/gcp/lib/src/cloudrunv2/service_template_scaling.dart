// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTemplateScaling({
  /// Determines a threshold for concurrency utilization before scaling begins. Accepted values are between 0.1 and 0.95 (inclusive) or 0.0 to disable concurrency utilization as threshold for scaling. CPU and concurrency scaling cannot both be disabled.
  final pulumi.Input<double?>? concurrencyUtilization,

  /// Determines a threshold for CPU utilization before scaling begins. Accepted values are between 0.1 and 0.95 (inclusive) or 0.0 to disable CPU utilization as threshold for scaling. CPU and concurrency scaling cannot both be disabled.
  final pulumi.Input<double?>? cpuUtilization,

  /// Combined maximum number of instances for all revisions receiving traffic.
  final pulumi.Input<int?>? maxInstanceCount,

  /// Minimum number of instances for the service, to be divided among all revisions receiving traffic.
  final pulumi.Input<int?>? minInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrencyUtilization': ?concurrencyUtilization,
      'cpuUtilization': ?cpuUtilization,
      'maxInstanceCount': ?maxInstanceCount,
      'minInstanceCount': ?minInstanceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrencyUtilization: pulumi.decodeOptionalInput(
        map['concurrencyUtilization'],
        pulumi.decodeNumber,
      ),
      cpuUtilization: pulumi.decodeOptionalInput(
        map['cpuUtilization'],
        pulumi.decodeNumber,
      ),
      maxInstanceCount: pulumi.decodeOptionalInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
