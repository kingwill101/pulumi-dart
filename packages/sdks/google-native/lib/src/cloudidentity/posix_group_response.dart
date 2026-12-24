// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// POSIX Group definition to represent a group in a POSIX compliant system.
class const PosixGroupResponse({
  /// GID of the POSIX group.
  required final pulumi.Input<String> gid,

  /// Name of the POSIX group.
  required final pulumi.Input<String> name,

  /// System identifier for which group name and gid apply to. If not specified it will default to empty value.
  required final pulumi.Input<String> systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gid': gid, 'name': name, 'systemId': systemId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeInput(map['gid'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      systemId: pulumi.decodeInput(map['systemId'], pulumi.decodeString),
    );
  }
}
