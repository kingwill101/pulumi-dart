// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an Access Control Rule Identity.
class const AccessControlRulesIdentityResponse({
  /// The path to the executable.
  final pulumi.Input<String?>? exePath,

  /// The groupName corresponding to this identity.
  final pulumi.Input<String?>? groupName,

  /// The name of the identity.
  required final pulumi.Input<String> name,

  /// The process name of the executable.
  final pulumi.Input<String?>? processName,

  /// The username corresponding to this identity.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exePath': ?exePath,
      'groupName': ?groupName,
      'name': name,
      'processName': ?processName,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exePath: pulumi.decodeOptionalInput(map['exePath'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      processName: pulumi.decodeOptionalInput(
        map['processName'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
