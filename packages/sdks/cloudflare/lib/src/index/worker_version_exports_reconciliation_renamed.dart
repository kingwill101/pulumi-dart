// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionExportsReconciliationRenamed({
  /// The original (source) class name.
  final pulumi.Input<String?>? from,

  /// The new class name (`renamedTo`).
  final pulumi.Input<String?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': ?from, 'to': ?to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalInput(map['from'], pulumi.decodeString),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
    );
  }
}
