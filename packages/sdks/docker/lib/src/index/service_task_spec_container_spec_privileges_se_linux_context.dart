// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext({
  /// Disable SELinux
  final pulumi.Input<bool?>? disable,

  /// SELinux level label
  final pulumi.Input<String?>? level,

  /// SELinux role label
  final pulumi.Input<String?>? role,

  /// SELinux type label
  final pulumi.Input<String?>? type,

  /// SELinux user label
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disable': ?disable,
      'level': ?level,
      'role': ?role,
      'type': ?type,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disable: pulumi.decodeOptionalInput(map['disable'], pulumi.decodeBool),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
