// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A machine reference with a hint of the machine's name and operating system.
class const MachineReferenceWithHintsResponse({
  /// Last known display name.
  required final pulumi.Input<String> displayNameHint,

  /// Resource URI.
  required final pulumi.Input<String> id,

  /// Specifies the sub-class of the reference.
  /// Expected value is 'ref:machinewithhints'.
  required final pulumi.Input<String> kind,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Last known operating system family.
  required final pulumi.Input<String> osFamilyHint,

  /// Resource type qualifier.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayNameHint': displayNameHint,
      'id': id,
      'kind': kind,
      'name': name,
      'osFamilyHint': osFamilyHint,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayNameHint: pulumi.decodeInput(
        map['displayNameHint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osFamilyHint: pulumi.decodeInput(
        map['osFamilyHint'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
