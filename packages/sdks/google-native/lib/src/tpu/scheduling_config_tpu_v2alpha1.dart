// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the scheduling options for this node.
class const SchedulingConfigTpuV2alpha1({
  /// Defines whether the node is preemptible.
  final pulumi.Input<bool?>? preemptible,

  /// Whether the node is created under a reservation.
  final pulumi.Input<bool?>? reserved,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preemptible': ?preemptible,
      'reserved': ?reserved,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      reserved: pulumi.decodeOptionalInput(map['reserved'], pulumi.decodeBool),
    );
  }
}
