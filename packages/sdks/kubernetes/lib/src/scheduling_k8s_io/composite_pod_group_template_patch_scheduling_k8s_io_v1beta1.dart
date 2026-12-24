// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_disruption_mode_patch_scheduling_k8s_io_v1beta1.dart';
import 'composite_pod_group_scheduling_constraints_patch_scheduling_k8s_io_v1beta1.dart';
import 'composite_pod_group_scheduling_policy_patch_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_template_patch_scheduling_k8s_io_v1beta1.dart';

/// CompositePodGroupTemplate represents a template for a CompositePodGroup with a scheduling policy.
class const CompositePodGroupTemplatePatchSchedulingK8sIoV1beta1({
  /// compositePodGroupTemplates is the list of templates for children CompositePodGroups. The maximum number of templates is 8. At least one entry in CompositePodGroupTemplates or PodGroupTemplates must be set.
  final pulumi.Input<
    List<CompositePodGroupTemplatePatchSchedulingK8sIoV1beta1>?
  >?
  compositePodGroupTemplates,

  /// disruptionMode defines the mode in which a given CompositePodGroup can be disrupted. One of Single, All. This field is immutable.
  final pulumi.Input<CompositeDisruptionModePatchSchedulingK8sIoV1beta1?>?
  disruptionMode,

  /// name is a unique identifier for the CompositePodGroupTemplate within the Workload. It must be a DNS label. This field is required.
  final pulumi.Input<String?>? name,

  /// podGroupTemplates is the list of templates for children PodGroups. The maximum number of templates is 8. At least one entry in CompositePodGroupTemplates or PodGroupTemplates must be set.
  final pulumi.Input<List<PodGroupTemplatePatchSchedulingK8sIoV1beta1>?>?
  podGroupTemplates,

  /// preemptionPolicy is the Policy for preempting pods/podgroups with lower priority. One of Never, PreemptLowerPriority. This field is immutable. This field is available only when the PodGroupPreemptionPolicy feature gate is enabled.
  final pulumi.Input<String?>? preemptionPolicy,

  /// priority is the value of priority of composite pod groups created from this template. Various system components use this field to find the priority of the composite pod group. When Priority Admission Controller is enabled, it prevents users from setting this field. The admission controller populates this field from PriorityClassName. The higher the value, the higher the priority. This field is immutable.
  final pulumi.Input<int?>? priority,

  /// priorityClassName indicates the priority that should be considered when scheduling a composite pod group created from this template. If no priority class is specified, admission control can set this to the global default priority class if it exists. Otherwise, composite pod groups created from this template will have the priority set to zero. This field is immutable.
  final pulumi.Input<String?>? priorityClassName,

  /// schedulingConstraints defines optional scheduling constraints (e.g. topology) for this CompositePodGroupTemplate. This field is immutable.
  final pulumi.Input<
    CompositePodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1?
  >?
  schedulingConstraints,

  /// schedulingPolicy defines the scheduling policy for this template.
  final pulumi.Input<
    CompositePodGroupSchedulingPolicyPatchSchedulingK8sIoV1beta1?
  >?
  schedulingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compositePodGroupTemplates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CompositePodGroupTemplatePatchSchedulingK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            compositePodGroupTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  CompositePodGroupTemplatePatchSchedulingK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disruptionMode':
          ?pulumi.Input.mapOptionalInputValue<
            CompositeDisruptionModePatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(disruptionMode, (value) => value.toMap()),
      'name': ?name,
      'podGroupTemplates':
          ?pulumi.Input.mapOptionalInputValue<
            List<PodGroupTemplatePatchSchedulingK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            podGroupTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  PodGroupTemplatePatchSchedulingK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preemptionPolicy': ?preemptionPolicy,
      'priority': ?priority,
      'priorityClassName': ?priorityClassName,
      'schedulingConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            CompositePodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(schedulingConstraints, (value) => value.toMap()),
      'schedulingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CompositePodGroupSchedulingPolicyPatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(schedulingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compositePodGroupTemplates: pulumi.decodeOptionalInput(
        map['compositePodGroupTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          CompositePodGroupTemplatePatchSchedulingK8sIoV1beta1.fromMap,
        ),
      ),
      disruptionMode: pulumi.decodeOptionalObjectInput(
        map['disruptionMode'],
        CompositeDisruptionModePatchSchedulingK8sIoV1beta1.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      podGroupTemplates: pulumi.decodeOptionalInput(
        map['podGroupTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          PodGroupTemplatePatchSchedulingK8sIoV1beta1.fromMap,
        ),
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
      schedulingConstraints: pulumi.decodeOptionalObjectInput(
        map['schedulingConstraints'],
        CompositePodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1
            .fromMap,
      ),
      schedulingPolicy: pulumi.decodeOptionalObjectInput(
        map['schedulingPolicy'],
        CompositePodGroupSchedulingPolicyPatchSchedulingK8sIoV1beta1.fromMap,
      ),
    );
  }
}
