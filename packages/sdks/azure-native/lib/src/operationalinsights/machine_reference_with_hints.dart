// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A machine reference with a hint of the machine's name and operating system.
class const MachineReferenceWithHints({
  /// Resource URI.
  required final pulumi.Input<String> id,

  /// Specifies the sub-class of the reference.
  /// Expected value is 'ref:machinewithhints'.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
