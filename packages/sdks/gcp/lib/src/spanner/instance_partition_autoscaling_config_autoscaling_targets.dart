// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePartitionAutoscalingConfigAutoscalingTargets({
  /// Specifies the target high priority cpu utilization percentage that the autoscaler
  /// should be trying to achieve for the instance partition.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization).
  final pulumi.Input<int?>? highPriorityCpuUtilizationPercent,

  /// Specifies the target storage utilization percentage that the autoscaler
  /// should be trying to achieve for the instance partition.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization).
  final pulumi.Input<int?>? storageUtilizationPercent,

  /// Specifies the target total cpu utilization percentage that the autoscaler
  /// should be trying to achieve for the instance partition.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization). The valid range is [10, 90] inclusive.
  /// If not specified or set to 0, the autoscaler will skip scaling based on total cpu utilization.
  /// The value should be higher than highPriorityCpuUtilizationPercent if present.
  final pulumi.Input<int?>? totalCpuUtilizationPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'highPriorityCpuUtilizationPercent': ?highPriorityCpuUtilizationPercent,
      'storageUtilizationPercent': ?storageUtilizationPercent,
      'totalCpuUtilizationPercent': ?totalCpuUtilizationPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      highPriorityCpuUtilizationPercent: pulumi.decodeOptionalInput(
        map['highPriorityCpuUtilizationPercent'],
        pulumi.decodeInt,
      ),
      storageUtilizationPercent: pulumi.decodeOptionalInput(
        map['storageUtilizationPercent'],
        pulumi.decodeInt,
      ),
      totalCpuUtilizationPercent: pulumi.decodeOptionalInput(
        map['totalCpuUtilizationPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
