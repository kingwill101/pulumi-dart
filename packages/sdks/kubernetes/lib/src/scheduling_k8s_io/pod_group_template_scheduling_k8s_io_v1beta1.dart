// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disruption_mode_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_resource_claim_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_scheduling_constraints_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_scheduling_policy_scheduling_k8s_io_v1beta1.dart';

/// PodGroupTemplate represents a template for a set of pods with a scheduling policy.
class const PodGroupTemplateSchedulingK8sIoV1beta1({
  /// disruptionMode defines the mode in which a given PodGroup can be disrupted. One of Single, All. This field is immutable.
  final pulumi.Input<DisruptionModeSchedulingK8sIoV1beta1?>? disruptionMode,

  /// name is a unique identifier for the PodGroupTemplate within the Workload. It must be a DNS label. This field is immutable.
  required final pulumi.Input<String> name,

  /// preemptionPolicy is the Policy for preempting pods/podgroups with lower priority. One of Never, PreemptLowerPriority. This field is immutable. This field is available only when the PodGroupPreemptionPolicy feature gate is enabled.
  final pulumi.Input<String?>? preemptionPolicy,

  /// priority is the value of priority of pod groups created from this template. Various system components use this field to find the priority of the pod group. The higher the value, the higher the priority. This field is immutable.
  final pulumi.Input<int?>? priority,

  /// priorityClassName indicates the priority that should be considered when scheduling a pod group created from this template. This field is immutable.
  final pulumi.Input<String?>? priorityClassName,

  /// resourceClaims defines which ResourceClaims may be shared among Pods in the group. Pods consume the devices allocated to a PodGroup's claim by defining a claim in its own Spec.ResourceClaims that matches the PodGroup's claim exactly. The claim must have the same name and refer to the same ResourceClaim or ResourceClaimTemplate.
  ///
  /// This is a beta-level field and requires that the DRAWorkloadResourceClaims feature gate is enabled.
  ///
  /// This field is immutable.
  final pulumi.Input<List<PodGroupResourceClaimSchedulingK8sIoV1beta1>?>?
  resourceClaims,

  /// schedulingConstraints defines optional scheduling constraints (e.g. topology) for this PodGroupTemplate. This field is only available when the TopologyAwareWorkloadScheduling feature gate is enabled. This field is immutable.
  final pulumi.Input<PodGroupSchedulingConstraintsSchedulingK8sIoV1beta1?>?
  schedulingConstraints,

  /// schedulingPolicy defines the scheduling policy for this PodGroupTemplate.
  required final pulumi.Input<PodGroupSchedulingPolicySchedulingK8sIoV1beta1>
  schedulingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disruptionMode':
          ?pulumi.Input.mapOptionalInputValue<
            DisruptionModeSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(disruptionMode, (value) => value.toMap()),
      'name': name,
      'preemptionPolicy': ?preemptionPolicy,
      'priority': ?priority,
      'priorityClassName': ?priorityClassName,
      'resourceClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<PodGroupResourceClaimSchedulingK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            resourceClaims,
            (value) =>
                pulumi.Input.encodeList<
                  PodGroupResourceClaimSchedulingK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedulingConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            PodGroupSchedulingConstraintsSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(schedulingConstraints, (value) => value.toMap()),
      'schedulingPolicy':
          pulumi.Input.mapInputValue<
            PodGroupSchedulingPolicySchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(schedulingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disruptionMode: pulumi.decodeOptionalObjectInput(
        map['disruptionMode'],
        DisruptionModeSchedulingK8sIoV1beta1.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
          PodGroupResourceClaimSchedulingK8sIoV1beta1.fromMap,
        ),
      ),
      schedulingConstraints: pulumi.decodeOptionalObjectInput(
        map['schedulingConstraints'],
        PodGroupSchedulingConstraintsSchedulingK8sIoV1beta1.fromMap,
      ),
      schedulingPolicy: pulumi.decodeObjectInput(
        map['schedulingPolicy'],
        PodGroupSchedulingPolicySchedulingK8sIoV1beta1.fromMap,
      ),
    );
  }
}
