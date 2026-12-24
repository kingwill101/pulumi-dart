// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disruption_mode_patch_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_resource_claim_patch_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_scheduling_constraints_patch_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_scheduling_policy_patch_scheduling_k8s_io_v1beta1.dart';
import 'workload_reference_patch_scheduling_k8s_io_v1beta1.dart';

/// PodGroupSpec defines the desired state of a PodGroup.
class const PodGroupSpecPatchSchedulingK8sIoV1beta1({
  /// disruptionMode defines the mode in which a given PodGroup can be disrupted. Controllers are expected to fill this field by copying it from a PodGroupTemplate. One of Single, All. Defaults to Single if unset. This field is immutable.
  final pulumi.Input<DisruptionModePatchSchedulingK8sIoV1beta1?>?
  disruptionMode,

  /// parentCompositePodGroupName contains the name of the parent composite pod group within the same namespace as this pod group. If it's nil, then this pod group is a root of a workload's hierarchy. This field is used only when the CompositePodGroup feature gate is enabled. This field is immutable.
  final pulumi.Input<String?>? parentCompositePodGroupName,

  /// preemptionPolicy is the Policy for preempting pods/podgroups with lower priority. One of Never, PreemptLowerPriority. Defaults to PreemptLowerPriority if unset. When Priority Admission Controller is enabled, it populates this field from PriorityClassName, and defaults to PreemptLowerPriority if value is unset in PriorityClass. This field is immutable. This field is available only when the PodGroupPreemptionPolicy feature gate is enabled.
  final pulumi.Input<String?>? preemptionPolicy,

  /// priority is the value of priority of this pod group. Various system components use this field to find the priority of the pod group. When Priority Admission Controller is enabled, it prevents users from setting this field. The admission controller populates this field from PriorityClassName. The higher the value, the higher the priority. This field is immutable.
  final pulumi.Input<int?>? priority,

  /// priorityClassName defines the priority that should be considered when scheduling this pod group. Controllers are expected to fill this field by copying it from a PodGroupTemplate. Otherwise, it is validated and resolved similarly to the PriorityClassName on PodGroupTemplate (i.e. if no priority class is specified, admission control can set this to the global default priority class if it exists. Otherwise, the pod group's priority will be zero). This field is immutable.
  final pulumi.Input<String?>? priorityClassName,

  /// resourceClaims defines which ResourceClaims may be shared among Pods in the group. Pods consume the devices allocated to a PodGroup's claim by defining a claim in its own Spec.ResourceClaims that matches the PodGroup's claim exactly. The claim must have the same name and refer to the same ResourceClaim or ResourceClaimTemplate.
  ///
  /// This is a beta-level field and requires that the DRAWorkloadResourceClaims feature gate is enabled.
  ///
  /// This field is immutable.
  final pulumi.Input<List<PodGroupResourceClaimPatchSchedulingK8sIoV1beta1>?>?
  resourceClaims,

  /// schedulingConstraints defines optional scheduling constraints (e.g. topology) for this PodGroup. Controllers are expected to fill this field by copying it from a PodGroupTemplate. This field is immutable. This field is only available when the TopologyAwareWorkloadScheduling feature gate is enabled.
  final pulumi.Input<PodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1?>?
  schedulingConstraints,

  /// schedulingPolicy defines the scheduling policy for this instance of the PodGroup. Controllers are expected to fill this field by copying it from a PodGroupTemplate.
  final pulumi.Input<PodGroupSchedulingPolicyPatchSchedulingK8sIoV1beta1?>?
  schedulingPolicy,

  /// workloadRef references an optional PodGroup template within the Workload object that was used to create the PodGroup. This field is immutable.
  final pulumi.Input<WorkloadReferencePatchSchedulingK8sIoV1beta1?>?
  workloadRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disruptionMode':
          ?pulumi.Input.mapOptionalInputValue<
            DisruptionModePatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(disruptionMode, (value) => value.toMap()),
      'parentCompositePodGroupName': ?parentCompositePodGroupName,
      'preemptionPolicy': ?preemptionPolicy,
      'priority': ?priority,
      'priorityClassName': ?priorityClassName,
      'resourceClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<PodGroupResourceClaimPatchSchedulingK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            resourceClaims,
            (value) =>
                pulumi.Input.encodeList<
                  PodGroupResourceClaimPatchSchedulingK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedulingConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            PodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(schedulingConstraints, (value) => value.toMap()),
      'schedulingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PodGroupSchedulingPolicyPatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(schedulingPolicy, (value) => value.toMap()),
      'workloadRef':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadReferencePatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(workloadRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disruptionMode: pulumi.decodeOptionalObjectInput(
        map['disruptionMode'],
        DisruptionModePatchSchedulingK8sIoV1beta1.fromMap,
      ),
      parentCompositePodGroupName: pulumi.decodeOptionalInput(
        map['parentCompositePodGroupName'],
        pulumi.decodeString,
      ),
      preemptionPolicy: pulumi.decodeOptionalInput(
        map['preemptionPolicy'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      priorityClassName: pulumi.decodeOptionalInput(
        map['priorityClassName'],
        pulumi.decodeString,
      ),
      resourceClaims: pulumi.decodeOptionalInput(
        map['resourceClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          PodGroupResourceClaimPatchSchedulingK8sIoV1beta1.fromMap,
        ),
      ),
      schedulingConstraints: pulumi.decodeOptionalObjectInput(
        map['schedulingConstraints'],
        PodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1.fromMap,
      ),
      schedulingPolicy: pulumi.decodeOptionalObjectInput(
        map['schedulingPolicy'],
        PodGroupSchedulingPolicyPatchSchedulingK8sIoV1beta1.fromMap,
      ),
      workloadRef: pulumi.decodeOptionalObjectInput(
        map['workloadRef'],
        WorkloadReferencePatchSchedulingK8sIoV1beta1.fromMap,
      ),
    );
  }
}
