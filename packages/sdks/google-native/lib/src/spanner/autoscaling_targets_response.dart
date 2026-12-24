// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The autoscaling targets for an instance.
class const AutoscalingTargetsResponse({
  /// The target high priority cpu utilization percentage that the autoscaler should be trying to achieve for the instance. This number is on a scale from 0 (no utilization) to 100 (full utilization). The valid range is [10, 90] inclusive.
  required final pulumi.Input<int> highPriorityCpuUtilizationPercent,

  /// The target storage utilization percentage that the autoscaler should be trying to achieve for the instance. This number is on a scale from 0 (no utilization) to 100 (full utilization). The valid range is [10, 100] inclusive.
  required final pulumi.Input<int> storageUtilizationPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'highPriorityCpuUtilizationPercent': highPriorityCpuUtilizationPercent,
      'storageUtilizationPercent': storageUtilizationPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      highPriorityCpuUtilizationPercent: pulumi.decodeInput(
        map['highPriorityCpuUtilizationPercent'],
        pulumi.decodeInt,
      ),
      storageUtilizationPercent: pulumi.decodeInput(
        map['storageUtilizationPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
