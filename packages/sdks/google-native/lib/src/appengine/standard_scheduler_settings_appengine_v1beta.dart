// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheduler settings for standard environment.
class const StandardSchedulerSettingsAppengineV1beta({
  /// Maximum number of instances to run for this version. Set to zero to disable max_instances configuration.
  final pulumi.Input<int?>? maxInstances,

  /// Minimum number of instances to run for this version. Set to zero to disable min_instances configuration.
  final pulumi.Input<int?>? minInstances,

  /// Target CPU utilization ratio to maintain when scaling.
  final pulumi.Input<double?>? targetCpuUtilization,

  /// Target throughput utilization ratio to maintain when scaling
  final pulumi.Input<double?>? targetThroughputUtilization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInstances': ?maxInstances,
      'minInstances': ?minInstances,
      'targetCpuUtilization': ?targetCpuUtilization,
      'targetThroughputUtilization': ?targetThroughputUtilization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInstances: pulumi.decodeOptionalInput(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptionalInput(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      targetCpuUtilization: pulumi.decodeOptionalInput(
        map['targetCpuUtilization'],
        pulumi.decodeNumber,
      ),
      targetThroughputUtilization: pulumi.decodeOptionalInput(
        map['targetThroughputUtilization'],
        pulumi.decodeNumber,
      ),
    );
  }
}
