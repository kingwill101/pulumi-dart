// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2VmSchedulingConfig({
  /// Defines whether the node is preemptible.
  final pulumi.Input<bool?>? preemptible,

  /// Whether the node is created under a reservation.
  final pulumi.Input<bool?>? reserved,

  /// Optional. Defines whether the node is Spot VM.
  final pulumi.Input<bool?>? spot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preemptible': ?preemptible,
      'reserved': ?reserved,
      'spot': ?spot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      reserved: pulumi.decodeOptionalInput(map['reserved'], pulumi.decodeBool),
      spot: pulumi.decodeOptionalInput(map['spot'], pulumi.decodeBool),
    );
  }
}
