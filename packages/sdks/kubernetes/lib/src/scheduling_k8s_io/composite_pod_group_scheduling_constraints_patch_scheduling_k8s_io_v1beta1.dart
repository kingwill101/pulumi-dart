// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topology_constraint_patch_scheduling_k8s_io_v1beta1.dart';

/// CompositePodGroupSchedulingConstraints defines scheduling constraints (e.g. topology) for a CompositePodGroup.
class const CompositePodGroupSchedulingConstraintsPatchSchedulingK8sIoV1beta1({
  /// topology defines the topology constraints for the composite pod group. Currently only a single topology constraint can be specified. This may change in the future.
  final pulumi.Input<List<TopologyConstraintPatchSchedulingK8sIoV1beta1>?>?
  topology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topology':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopologyConstraintPatchSchedulingK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            topology,
            (value) =>
                pulumi.Input.encodeList<
                  TopologyConstraintPatchSchedulingK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topology: pulumi.decodeOptionalInput(
        map['topology'],
        (value) => pulumi.decodeObjectList(
          value,
          TopologyConstraintPatchSchedulingK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
