// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_limits_response.dart';
import 'autoscaling_targets_response.dart';

/// Autoscaling config for a cluster.
class const ClusterAutoscalingConfigResponse({
  /// Autoscaling limits for this cluster.
  required final pulumi.Input<AutoscalingLimitsResponse> autoscalingLimits,

  /// Autoscaling targets for this cluster.
  required final pulumi.Input<AutoscalingTargetsResponse> autoscalingTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingLimits':
          pulumi.Input.mapInputValue<
            AutoscalingLimitsResponse,
            Map<String, dynamic>
          >(autoscalingLimits, (value) => value.toMap()),
      'autoscalingTargets':
          pulumi.Input.mapInputValue<
            AutoscalingTargetsResponse,
            Map<String, dynamic>
          >(autoscalingTargets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingLimits: pulumi.decodeObjectInput(
        map['autoscalingLimits'],
        AutoscalingLimitsResponse.fromMap,
      ),
      autoscalingTargets: pulumi.decodeObjectInput(
        map['autoscalingTargets'],
        AutoscalingTargetsResponse.fromMap,
      ),
    );
  }
}
