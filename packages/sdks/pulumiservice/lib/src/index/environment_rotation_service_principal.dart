// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class EnvironmentRotationServicePrincipal {
  /// The login of a user-defined service principal, the `login` output of a `ServicePrincipal` resource. Conflicts with `teamName`.
  final pulumi.Input<String?>? login;
  /// The name of a team, whose service principal runs the rotations with the team's roles. Conflicts with `login`.
  final pulumi.Input<String?>? teamName;

  /// Creates a new [EnvironmentRotationServicePrincipal].
  /// [login] The login of a user-defined service principal, the `login` output of a `ServicePrincipal` resource. Conflicts with `teamName`.
  /// [teamName] The name of a team, whose service principal runs the rotations with the team's roles. Conflicts with `login`.
  const EnvironmentRotationServicePrincipal({
    this.login,
    this.teamName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'login': ?login,
      'teamName': ?teamName,
    };
  }

  factory EnvironmentRotationServicePrincipal.fromMap(Map<String, dynamic> map) {
    return EnvironmentRotationServicePrincipal(
      login: (() { final guardedValue = map['login']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      teamName: (() { final guardedValue = map['teamName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
