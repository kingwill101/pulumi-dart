// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The node this Taint is attached to has the "effect" on any pod that does not tolerate the Taint.
class const TaintPatch({
  /// Required. The effect of the taint on pods that do not tolerate the taint. Valid effects are NoSchedule, PreferNoSchedule and NoExecute.
  final pulumi.Input<String?>? effect,

  /// Required. The taint key to be applied to a node.
  final pulumi.Input<String?>? key,

  /// TimeAdded represents the time at which the taint was added.
  final pulumi.Input<String?>? timeAdded,

  /// The taint value corresponding to the taint key.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effect': ?effect,
      'key': ?key,
      'timeAdded': ?timeAdded,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeOptionalInput(map['effect'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      timeAdded: pulumi.decodeOptionalInput(
        map['timeAdded'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
