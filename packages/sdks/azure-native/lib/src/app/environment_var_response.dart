// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container App container environment variable.
class const EnvironmentVarResponse({
  /// Environment variable name.
  final pulumi.Input<String?>? name,

  /// Name of the Container App secret from which to pull the environment variable value.
  final pulumi.Input<String?>? secretRef,

  /// Non-secret environment variable value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'secretRef': ?secretRef,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretRef: pulumi.decodeOptionalInput(
        map['secretRef'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
