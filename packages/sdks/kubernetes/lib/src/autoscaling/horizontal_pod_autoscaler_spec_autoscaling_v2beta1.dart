// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_autoscaling_v2beta1.dart';
import 'metric_spec_autoscaling_v2beta1.dart';

/// HorizontalPodAutoscalerSpec describes the desired functionality of the HorizontalPodAutoscaler.
class const HorizontalPodAutoscalerSpecAutoscalingV2beta1({
  /// maxReplicas is the upper limit for the number of replicas to which the autoscaler can scale up. It cannot be less that minReplicas.
  required final pulumi.Input<int> maxReplicas,

  /// metrics contains the specifications for which to use to calculate the desired replica count (the maximum replica count across all metrics will be used).  The desired replica count is calculated multiplying the ratio between the target value and the current value by the current number of pods.  Ergo, metrics used must decrease as the pod count is increased, and vice-versa.  See the individual metric source types for more information about how each type of metric must respond.
  final pulumi.Input<List<MetricSpecAutoscalingV2beta1>?>? metrics,

  /// minReplicas is the lower limit for the number of replicas to which the autoscaler can scale down.  It defaults to 1 pod.  minReplicas is allowed to be 0 if the alpha feature gate HPAScaleToZero is enabled and at least one Object or External metric is configured.  Scaling is active as long as at least one metric value is available.
  final pulumi.Input<int?>? minReplicas,

  /// scaleTargetRef points to the target resource to scale, and is used to the pods for which metrics should be collected, as well as to actually change the replica count.
  required final pulumi.Input<CrossVersionObjectReferenceAutoscalingV2beta1>
  scaleTargetRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicas': maxReplicas,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricSpecAutoscalingV2beta1>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  MetricSpecAutoscalingV2beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minReplicas': ?minReplicas,
      'scaleTargetRef':
          pulumi.Input.mapInputValue<
            CrossVersionObjectReferenceAutoscalingV2beta1,
            Map<String, dynamic>
          >(scaleTargetRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicas: pulumi.decodeInput(map['maxReplicas'], pulumi.decodeInt),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          MetricSpecAutoscalingV2beta1.fromMap,
        ),
      ),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
      scaleTargetRef: pulumi.decodeObjectInput(
        map['scaleTargetRef'],
        CrossVersionObjectReferenceAutoscalingV2beta1.fromMap,
      ),
    );
  }
}
