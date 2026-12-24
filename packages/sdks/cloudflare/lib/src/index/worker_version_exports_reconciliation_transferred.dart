// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionExportsReconciliationTransferred({
  /// The source class name that was transferred.
  final pulumi.Input<String?>? class_,

  /// The transfer phase. Currently always `committed`.
  final pulumi.Input<String?>? phase,

  /// The destination script that now owns the namespace.
  final pulumi.Input<String?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'class': ?class_, 'phase': ?phase, 'to': ?to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      class_: pulumi.decodeOptionalInput(map['class'], pulumi.decodeString),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
    );
  }
}
