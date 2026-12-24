// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// current status of a horizontal pod autoscaler
class const HorizontalPodAutoscalerStatusPatch({
  /// currentCPUUtilizationPercentage is the current average CPU utilization over all pods, represented as a percentage of requested CPU, e.g. 70 means that an average pod is using now 70% of its requested CPU.
  final pulumi.Input<int?>? currentCPUUtilizationPercentage,

  /// currentReplicas is the current number of replicas of pods managed by this autoscaler.
  final pulumi.Input<int?>? currentReplicas,

  /// desiredReplicas is the  desired number of replicas of pods managed by this autoscaler.
  final pulumi.Input<int?>? desiredReplicas,

  /// lastScaleTime is the last time the HorizontalPodAutoscaler scaled the number of pods; used by the autoscaler to control how often the number of pods is changed.
  final pulumi.Input<String?>? lastScaleTime,

  /// observedGeneration is the most recent generation observed by this autoscaler.
  final pulumi.Input<int?>? observedGeneration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentCPUUtilizationPercentage': ?currentCPUUtilizationPercentage,
      'currentReplicas': ?currentReplicas,
      'desiredReplicas': ?desiredReplicas,
      'lastScaleTime': ?lastScaleTime,
      'observedGeneration': ?observedGeneration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentCPUUtilizationPercentage: pulumi.decodeOptionalInput(
        map['currentCPUUtilizationPercentage'],
        pulumi.decodeInt,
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
