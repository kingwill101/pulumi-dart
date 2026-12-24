// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Self referenced tumbling window trigger dependency.
class const SelfDependencyTumblingWindowTriggerReferenceResponse({
  /// Timespan applied to the start time of a tumbling window when evaluating dependency.
  required final pulumi.Input<String> offset,

  /// The size of the window when evaluating the dependency. If undefined the frequency of the tumbling window will be used.
  final pulumi.Input<String?>? size,

  /// The type of dependency reference.
  /// Expected value is 'SelfDependencyTumblingWindowTriggerReference'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'offset': offset, 'size': ?size, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offset: pulumi.decodeInput(map['offset'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
