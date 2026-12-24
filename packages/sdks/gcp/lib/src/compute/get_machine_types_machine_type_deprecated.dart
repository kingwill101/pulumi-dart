// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMachineTypesMachineTypeDeprecated({
  /// The URL of the suggested replacement for a deprecated machine type.
  required final pulumi.Input<String> replacement,

  /// The deprecation state of this resource. This can be `ACTIVE`, `DEPRECATED`, `OBSOLETE`, or `DELETED`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replacement': replacement, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replacement: pulumi.decodeInput(map['replacement'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
