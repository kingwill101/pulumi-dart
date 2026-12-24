// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// POSIX Group definition to represent a group in a POSIX compliant system.
class const PosixGroup({
  /// GID of the POSIX group.
  final pulumi.Input<String?>? gid,

  /// Name of the POSIX group.
  final pulumi.Input<String?>? name,

  /// System identifier for which group name and gid apply to. If not specified it will default to empty value.
  final pulumi.Input<String?>? systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gid': ?gid, 'name': ?name, 'systemId': ?systemId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeOptionalInput(map['gid'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
    );
  }
}
