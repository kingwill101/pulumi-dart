// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_pod_group_template_patch_scheduling_k8s_io_v1beta1.dart';
import 'pod_group_template_patch_scheduling_k8s_io_v1beta1.dart';
import 'typed_local_object_reference_patch_scheduling_k8s_io_v1beta1.dart';

/// WorkloadSpec defines the desired state of a Workload.
class const WorkloadSpecPatchSchedulingK8sIoV1beta1({
  /// compositePodGroupTemplates is the list of CompositePodGroup templates that make up the Workload. The maximum number of templates is 8. This field is immutable. Exactly one of CompositePodGroupTemplates and PodGroupTemplates must be set.
  ///
  /// This field is used only when the CompositePodGroup feature gate is enabled.
  final pulumi.Input<
    List<CompositePodGroupTemplatePatchSchedulingK8sIoV1beta1>?
  >?
  compositePodGroupTemplates,

  /// controllerRef is an optional reference to the controlling object, such as a Deployment or Job. This field is intended for use by tools like CLIs to provide a link back to the original workload definition. This field is immutable.
  final pulumi.Input<TypedLocalObjectReferencePatchSchedulingK8sIoV1beta1?>?
  controllerRef,

  /// podGroupTemplates is the list of templates that make up the Workload. The maximum number of templates is 8. Templates cannot be added or removed after the workload is created. Existing templates may still be updated where their individual fields allow it. Exactly one of CompositePodGroupTemplates and PodGroupTemplates must be set.
  final pulumi.Input<List<PodGroupTemplatePatchSchedulingK8sIoV1beta1>?>?
  podGroupTemplates,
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
      'controllerRef':
          ?pulumi.Input.mapOptionalInputValue<
            TypedLocalObjectReferencePatchSchedulingK8sIoV1beta1,
            Map<String, dynamic>
          >(controllerRef, (value) => value.toMap()),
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
      controllerRef: pulumi.decodeOptionalObjectInput(
        map['controllerRef'],
        TypedLocalObjectReferencePatchSchedulingK8sIoV1beta1.fromMap,
      ),
      podGroupTemplates: pulumi.decodeOptionalInput(
        map['podGroupTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          PodGroupTemplatePatchSchedulingK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
