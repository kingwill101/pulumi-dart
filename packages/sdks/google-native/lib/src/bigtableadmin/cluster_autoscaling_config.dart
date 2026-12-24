// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_limits.dart';
import 'autoscaling_targets.dart';

/// Autoscaling config for a cluster.
class const ClusterAutoscalingConfig({
  /// Autoscaling limits for this cluster.
  required final pulumi.Input<AutoscalingLimits> autoscalingLimits,

  /// Autoscaling targets for this cluster.
  required final pulumi.Input<AutoscalingTargets> autoscalingTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingLimits':
          pulumi.Input.mapInputValue<AutoscalingLimits, Map<String, dynamic>>(
            autoscalingLimits,
            (value) => value.toMap(),
          ),
      'autoscalingTargets':
          pulumi.Input.mapInputValue<AutoscalingTargets, Map<String, dynamic>>(
            autoscalingTargets,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingLimits: pulumi.decodeObjectInput(
        map['autoscalingLimits'],
        AutoscalingLimits.fromMap,
      ),
      autoscalingTargets: pulumi.decodeObjectInput(
        map['autoscalingTargets'],
        AutoscalingTargets.fromMap,
      ),
    );
  }
}
