// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentRotationServicePrincipal({
  /// The login of a user-defined service principal, the `login` output of a `ServicePrincipal` resource. Conflicts with `teamName`.
  final pulumi.Input<String?>? login,

  /// The name of a team, whose service principal runs the rotations with the team's roles. Conflicts with `login`.
  final pulumi.Input<String?>? teamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'login': ?login, 'teamName': ?teamName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      teamName: pulumi.decodeOptionalInput(
        map['teamName'],
        pulumi.decodeString,
      ),
    );
  }
}
