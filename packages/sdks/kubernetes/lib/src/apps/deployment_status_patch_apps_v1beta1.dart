// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_condition_patch_apps_v1beta1.dart';

/// DeploymentStatus is the most recently observed status of the Deployment.
class const DeploymentStatusPatchAppsV1beta1({
  /// Total number of available pods (ready for at least minReadySeconds) targeted by this deployment.
  final pulumi.Input<int?>? availableReplicas,

  /// Count of hash collisions for the Deployment. The Deployment controller uses this field as a collision avoidance mechanism when it needs to create the name for the newest ReplicaSet.
  final pulumi.Input<int?>? collisionCount,

  /// Represents the latest available observations of a deployment's current state.
  final pulumi.Input<List<DeploymentConditionPatchAppsV1beta1>?>? conditions,

  /// The generation observed by the deployment controller.
  final pulumi.Input<int?>? observedGeneration,

  /// Total number of ready pods targeted by this deployment.
  final pulumi.Input<int?>? readyReplicas,

  /// Total number of non-terminated pods targeted by this deployment (their labels match the selector).
  final pulumi.Input<int?>? replicas,

  /// Total number of unavailable pods targeted by this deployment. This is the total number of pods that are still required for the deployment to have 100% available capacity. They may either be pods that are running but not yet available or pods that still have not been created.
  final pulumi.Input<int?>? unavailableReplicas,

  /// Total number of non-terminated pods targeted by this deployment that have the desired template spec.
  final pulumi.Input<int?>? updatedReplicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableReplicas': ?availableReplicas,
      'collisionCount': ?collisionCount,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentConditionPatchAppsV1beta1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentConditionPatchAppsV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'observedGeneration': ?observedGeneration,
      'readyReplicas': ?readyReplicas,
      'replicas': ?replicas,
      'unavailableReplicas': ?unavailableReplicas,
      'updatedReplicas': ?updatedReplicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableReplicas: pulumi.decodeOptionalInput(
        map['availableReplicas'],
        pulumi.decodeInt,
      ),
      collisionCount: pulumi.decodeOptionalInput(
        map['collisionCount'],
        pulumi.decodeInt,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentConditionPatchAppsV1beta1.fromMap,
        ),
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      readyReplicas: pulumi.decodeOptionalInput(
        map['readyReplicas'],
        pulumi.decodeInt,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      unavailableReplicas: pulumi.decodeOptionalInput(
        map['unavailableReplicas'],
        pulumi.decodeInt,
      ),
      updatedReplicas: pulumi.decodeOptionalInput(
        map['updatedReplicas'],
        pulumi.decodeInt,
      ),
    );
  }
}
