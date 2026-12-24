// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference.dart';

/// specification of a horizontal pod autoscaler.
class const HorizontalPodAutoscalerSpec({
  /// maxReplicas is the upper limit for the number of pods that can be set by the autoscaler; cannot be smaller than MinReplicas.
  required final pulumi.Input<int> maxReplicas,

  /// minReplicas is the lower limit for the number of replicas to which the autoscaler can scale down.  It defaults to 1 pod.  minReplicas is allowed to be 0 if the alpha feature gate HPAScaleToZero is enabled and at least one Object or External metric is configured.  Scaling is active as long as at least one metric value is available.
  final pulumi.Input<int?>? minReplicas,

  /// scaleTargetRef is the reference to scaled resource; horizontal pod autoscaler will learn the current resource consumption and will set the desired number of pods by using its Scale subresource.
  required final pulumi.Input<CrossVersionObjectReference> scaleTargetRef,

  /// targetCPUUtilizationPercentage is the target average CPU utilization (represented as a percentage of requested CPU) over all the pods; if not specified the default autoscaling policy will be used.
  final pulumi.Input<int?>? targetCPUUtilizationPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicas': maxReplicas,
      'minReplicas': ?minReplicas,
      'scaleTargetRef':
          pulumi.Input.mapInputValue<
            CrossVersionObjectReference,
            Map<String, dynamic>
          >(scaleTargetRef, (value) => value.toMap()),
      'targetCPUUtilizationPercentage': ?targetCPUUtilizationPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicas: pulumi.decodeInput(map['maxReplicas'], pulumi.decodeInt),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
      scaleTargetRef: pulumi.decodeObjectInput(
        map['scaleTargetRef'],
        CrossVersionObjectReference.fromMap,
      ),
      targetCPUUtilizationPercentage: pulumi.decodeOptionalInput(
        map['targetCPUUtilizationPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
