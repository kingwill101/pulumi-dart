// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topology_constraint.dart';

/// PodGroupSchedulingConstraints defines scheduling constraints (e.g. topology) for a PodGroup.
class const PodGroupSchedulingConstraints({
  /// Topology defines the topology constraints for the pod group. Currently only a single topology constraint can be specified. This may change in the future.
  final pulumi.Input<List<TopologyConstraint>?>? topology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topology':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopologyConstraint>,
            List<Map<String, dynamic>>
          >(
            topology,
            (value) =>
                pulumi.Input.encodeList<
                  TopologyConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topology: pulumi.decodeOptionalInput(
        map['topology'],
        (value) => pulumi.decodeObjectList(value, TopologyConstraint.fromMap),
      ),
    );
  }
}
