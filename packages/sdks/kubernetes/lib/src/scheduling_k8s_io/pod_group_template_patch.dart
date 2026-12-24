// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pod_group_resource_claim_patch.dart';
import 'pod_group_scheduling_constraints_patch.dart';
import 'pod_group_scheduling_policy_patch.dart';

/// PodGroupTemplate represents a template for a set of pods with a scheduling policy.
class const PodGroupTemplatePatch({
  /// DisruptionMode defines the mode in which a given PodGroup can be disrupted. One of Pod, PodGroup. This field is available only when the WorkloadAwarePreemption feature gate is enabled.
  final pulumi.Input<String?>? disruptionMode,

  /// Name is a unique identifier for the PodGroupTemplate within the Workload. It must be a DNS label. This field is immutable.
  final pulumi.Input<String?>? name,

  /// Priority is the value of priority of pod groups created from this template. Various system components use this field to find the priority of the pod group. When Priority Admission Controller is enabled, it prevents users from setting this field. The admission controller populates this field from PriorityClassName. The higher the value, the higher the priority. This field is available only when the WorkloadAwarePreemption feature gate is enabled.
  final pulumi.Input<int?>? priority,

  /// PriorityClassName indicates the priority that should be considered when scheduling a pod group created from this template. If no priority class is specified, admission control can set this to the global default priority class if it exists. Otherwise, pod groups created from this template will have the priority set to zero. This field is available only when the WorkloadAwarePreemption feature gate is enabled.
  final pulumi.Input<String?>? priorityClassName,

  /// ResourceClaims defines which ResourceClaims may be shared among Pods in the group. Pods consume the devices allocated to a PodGroup's claim by defining a claim in its own Spec.ResourceClaims that matches the PodGroup's claim exactly. The claim must have the same name and refer to the same ResourceClaim or ResourceClaimTemplate.
  ///
  /// This is an alpha-level field and requires that the DRAWorkloadResourceClaims feature gate is enabled.
  ///
  /// This field is immutable.
  final pulumi.Input<List<PodGroupResourceClaimPatch>?>? resourceClaims,

  /// SchedulingConstraints defines optional scheduling constraints (e.g. topology) for this PodGroupTemplate. This field is only available when the TopologyAwareWorkloadScheduling feature gate is enabled.
  final pulumi.Input<PodGroupSchedulingConstraintsPatch?>?
  schedulingConstraints,

  /// SchedulingPolicy defines the scheduling policy for this PodGroupTemplate.
  final pulumi.Input<PodGroupSchedulingPolicyPatch?>? schedulingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disruptionMode': ?disruptionMode,
      'name': ?name,
      'priority': ?priority,
      'priorityClassName': ?priorityClassName,
      'resourceClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<PodGroupResourceClaimPatch>,
            List<Map<String, dynamic>>
          >(
            resourceClaims,
            (value) =>
                pulumi.Input.encodeList<
                  PodGroupResourceClaimPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedulingConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            PodGroupSchedulingConstraintsPatch,
            Map<String, dynamic>
          >(schedulingConstraints, (value) => value.toMap()),
      'schedulingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PodGroupSchedulingPolicyPatch,
            Map<String, dynamic>
          >(schedulingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disruptionMode: pulumi.decodeOptionalInput(
        map['disruptionMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      priorityClassName: pulumi.decodeOptionalInput(
        map['priorityClassName'],
        pulumi.decodeString,
      ),
      resourceClaims: pulumi.decodeOptionalInput(
        map['resourceClaims'],
        (value) =>
            pulumi.decodeObjectList(value, PodGroupResourceClaimPatch.fromMap),
      ),
      schedulingConstraints: pulumi.decodeOptionalObjectInput(
        map['schedulingConstraints'],
        PodGroupSchedulingConstraintsPatch.fromMap,
      ),
      schedulingPolicy: pulumi.decodeOptionalObjectInput(
        map['schedulingPolicy'],
        PodGroupSchedulingPolicyPatch.fromMap,
      ),
    );
  }
}
