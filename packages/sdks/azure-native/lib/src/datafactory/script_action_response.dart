// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom script action to run on HDI ondemand cluster once it's up.
class const ScriptActionResponse({
  /// The user provided name of the script action.
  required final pulumi.Input<String> name,

  /// The parameters for the script action.
  final pulumi.Input<String?>? parameters,

  /// The node types on which the script action should be executed.
  required final pulumi.Input<dynamic> roles,

  /// The URI for the script action.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters': ?parameters,
      'roles': roles,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeInput(map['roles'], (value) => value),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
