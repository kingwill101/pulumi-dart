// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_limits_response.dart';
import 'autoscaling_targets_response.dart';

/// Autoscaling config for an instance.
class const AutoscalingConfigResponse({
  /// Autoscaling limits for an instance.
  required final pulumi.Input<AutoscalingLimitsResponse> autoscalingLimits,

  /// The autoscaling targets for an instance.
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
