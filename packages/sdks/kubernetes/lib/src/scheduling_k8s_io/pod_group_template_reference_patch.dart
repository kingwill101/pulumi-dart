// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_pod_group_template_reference_patch.dart';

/// PodGroupTemplateReference references a PodGroup template defined in some object (e.g. Workload). Exactly one reference must be set.
class const PodGroupTemplateReferencePatch({
  /// Workload references the PodGroupTemplate within the Workload object that was used to create the PodGroup.
  final pulumi.Input<WorkloadPodGroupTemplateReferencePatch?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workload':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadPodGroupTemplateReferencePatch,
            Map<String, dynamic>
          >(workload, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workload: pulumi.decodeOptionalObjectInput(
        map['workload'],
        WorkloadPodGroupTemplateReferencePatch.fromMap,
      ),
    );
  }
}
