// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'horizontal_pod_autoscaler_condition_patch_autoscaling_v2beta1.dart';
import 'metric_status_patch_autoscaling_v2beta1.dart';

/// HorizontalPodAutoscalerStatus describes the current status of a horizontal pod autoscaler.
class const HorizontalPodAutoscalerStatusPatchAutoscalingV2beta1({
  /// conditions is the set of conditions required for this autoscaler to scale its target, and indicates whether or not those conditions are met.
  final pulumi.Input<
    List<HorizontalPodAutoscalerConditionPatchAutoscalingV2beta1>?
  >?
  conditions,

  /// currentMetrics is the last read state of the metrics used by this autoscaler.
  final pulumi.Input<List<MetricStatusPatchAutoscalingV2beta1>?>?
  currentMetrics,

  /// currentReplicas is current number of replicas of pods managed by this autoscaler, as last seen by the autoscaler.
  final pulumi.Input<int?>? currentReplicas,

  /// desiredReplicas is the desired number of replicas of pods managed by this autoscaler, as last calculated by the autoscaler.
  final pulumi.Input<int?>? desiredReplicas,

  /// lastScaleTime is the last time the HorizontalPodAutoscaler scaled the number of pods, used by the autoscaler to control how often the number of pods is changed.
  final pulumi.Input<String?>? lastScaleTime,

  /// observedGeneration is the most recent generation observed by this autoscaler.
  final pulumi.Input<int?>? observedGeneration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HorizontalPodAutoscalerConditionPatchAutoscalingV2beta1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  HorizontalPodAutoscalerConditionPatchAutoscalingV2beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricStatusPatchAutoscalingV2beta1>,
            List<Map<String, dynamic>>
          >(
            currentMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  MetricStatusPatchAutoscalingV2beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentReplicas': ?currentReplicas,
      'desiredReplicas': ?desiredReplicas,
      'lastScaleTime': ?lastScaleTime,
      'observedGeneration': ?observedGeneration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          HorizontalPodAutoscalerConditionPatchAutoscalingV2beta1.fromMap,
        ),
      ),
      currentMetrics: pulumi.decodeOptionalInput(
        map['currentMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          MetricStatusPatchAutoscalingV2beta1.fromMap,
        ),
      ),
      currentReplicas: pulumi.decodeOptionalInput(
        map['currentReplicas'],
        pulumi.decodeInt,
      ),
      desiredReplicas: pulumi.decodeOptionalInput(
        map['desiredReplicas'],
        pulumi.decodeInt,
      ),
      lastScaleTime: pulumi.decodeOptionalInput(
        map['lastScaleTime'],
        pulumi.decodeString,
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
    );
  }
}
