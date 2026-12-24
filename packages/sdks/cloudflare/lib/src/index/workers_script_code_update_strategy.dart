// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptCodeUpdateStrategy({
  /// Set the maximum number of seconds to wait before forcing the update. When omitted, the default maximum delay applies.
  final pulumi.Input<double?>? maxDelay,

  /// Apply Durable Object code updates immediately.
  /// Available values: "immediate", "deferred".
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxDelay': ?maxDelay, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDelay: pulumi.decodeOptionalInput(
        map['maxDelay'],
        pulumi.decodeNumber,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
