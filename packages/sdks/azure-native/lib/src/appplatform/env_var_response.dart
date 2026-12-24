// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Spring Apps components' environment variable.
class const EnvVarResponse({
  /// Environment variable name.
  final pulumi.Input<String?>? name,

  /// secret environment variable value.
  final pulumi.Input<String?>? secretValue,

  /// Non-secret environment variable value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'secretValue': ?secretValue,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretValue: pulumi.decodeOptionalInput(
        map['secretValue'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
