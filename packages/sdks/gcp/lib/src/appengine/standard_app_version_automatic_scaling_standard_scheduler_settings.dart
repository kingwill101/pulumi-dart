// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StandardAppVersionAutomaticScalingStandardSchedulerSettings({
  /// Maximum number of instances to run for this version. Set to zero to disable maxInstances configuration.
  /// **Note:** Starting from March 2025, App Engine sets the maxInstances default for standard environment deployments to 20. This change doesn't impact existing apps. To override the default, specify a new value between 0 and 2147483647, and deploy a new version or redeploy over an existing version. To disable the maxInstances default configuration setting, specify the maximum permitted value 2147483647.
  final pulumi.Input<int?>? maxInstances,

  /// Minimum number of instances to run for this version. Set to zero to disable minInstances configuration.
  final pulumi.Input<int?>? minInstances,

  /// Target CPU utilization ratio to maintain when scaling. Should be a value in the range [0.50, 0.95], zero, or a negative value.
  final pulumi.Input<double?>? targetCpuUtilization,

  /// Target throughput utilization ratio to maintain when scaling. Should be a value in the range [0.50, 0.95], zero, or a negative value.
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
