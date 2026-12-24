// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SELinuxOptions are the labels to be applied to the container
class const SELinuxOptionsPatch({
  /// Level is SELinux level label that applies to the container.
  final pulumi.Input<String?>? level,

  /// Role is a SELinux role label that applies to the container.
  final pulumi.Input<String?>? role,

  /// Type is a SELinux type label that applies to the container.
  final pulumi.Input<String?>? type,

  /// User is a SELinux user label that applies to the container.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'level': ?level,
      'role': ?role,
      'type': ?type,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
