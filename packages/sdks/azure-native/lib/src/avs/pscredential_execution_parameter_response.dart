// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// a powershell credential object
class const PSCredentialExecutionParameterResponse({
  /// The parameter name
  required final pulumi.Input<String> name,

  /// password for login
  final pulumi.Input<String?>? password,

  /// script execution parameter type
  /// Expected value is 'Credential'.
  required final pulumi.Input<String> type,

  /// username for login
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'password': ?password,
      'type': type,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
