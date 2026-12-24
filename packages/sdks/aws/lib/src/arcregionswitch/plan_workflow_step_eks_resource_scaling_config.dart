// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_eks_resource_scaling_config_eks_cluster.dart';
import 'plan_workflow_step_eks_resource_scaling_config_kubernetes_resource_type.dart';
import 'plan_workflow_step_eks_resource_scaling_config_scaling_resource.dart';
import 'plan_workflow_step_eks_resource_scaling_config_ungraceful.dart';

class const PlanWorkflowStepEksResourceScalingConfig({
  /// Capacity monitoring approach. Valid values: `sampledMaxInLast24Hours`, `autoscalingMaxInLast24Hours`.
  required final pulumi.Input<String> capacityMonitoringApproach,

  /// EKS clusters. See `eksClusters` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEksResourceScalingConfigEksCluster>?>?
  eksClusters,

  /// Kubernetes resource type. See `kubernetesResourceType` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepEksResourceScalingConfigKubernetesResourceType>?
  >?
  kubernetesResourceTypes,

  /// Scaling resources. See `scalingResources` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepEksResourceScalingConfigScalingResource>?
  >?
  scalingResources,

  /// Target capacity percentage.
  required final pulumi.Input<int> targetPercent,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.eks_resource_scaling_config.ungraceful` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEksResourceScalingConfigUngraceful>?>?
  ungracefuls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityMonitoringApproach': capacityMonitoringApproach,
      'eksClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEksResourceScalingConfigEksCluster>,
            List<Map<String, dynamic>>
          >(
            eksClusters,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEksResourceScalingConfigEksCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kubernetesResourceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepEksResourceScalingConfigKubernetesResourceType
            >,
            List<Map<String, dynamic>>
          >(
            kubernetesResourceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEksResourceScalingConfigKubernetesResourceType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scalingResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEksResourceScalingConfigScalingResource>,
            List<Map<String, dynamic>>
          >(
            scalingResources,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEksResourceScalingConfigScalingResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetPercent': targetPercent,
      'timeoutMinutes': ?timeoutMinutes,
      'ungracefuls':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEksResourceScalingConfigUngraceful>,
            List<Map<String, dynamic>>
          >(
            ungracefuls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEksResourceScalingConfigUngraceful,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityMonitoringApproach: pulumi.decodeInput(
        map['capacityMonitoringApproach'],
        pulumi.decodeString,
      ),
      eksClusters: pulumi.decodeOptionalInput(
        map['eksClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEksResourceScalingConfigEksCluster.fromMap,
        ),
      ),
      kubernetesResourceTypes: pulumi.decodeOptionalInput(
        map['kubernetesResourceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEksResourceScalingConfigKubernetesResourceType
              .fromMap,
        ),
      ),
      scalingResources: pulumi.decodeOptionalInput(
        map['scalingResources'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEksResourceScalingConfigScalingResource.fromMap,
        ),
      ),
      targetPercent: pulumi.decodeInput(map['targetPercent'], pulumi.decodeInt),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
      ungracefuls: pulumi.decodeOptionalInput(
        map['ungracefuls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEksResourceScalingConfigUngraceful.fromMap,
        ),
      ),
    );
  }
}
