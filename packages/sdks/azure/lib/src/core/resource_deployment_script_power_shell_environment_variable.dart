// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceDeploymentScriptPowerShellEnvironmentVariable({
  /// Specifies the name of the environment variable.
  required final pulumi.Input<String> name,

  /// Specifies the value of the secure environment variable.
  final pulumi.Input<String?>? secureValue,

  /// Specifies the value of the environment variable.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secureValue': ?secureValue,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secureValue: pulumi.decodeOptionalInput(
        map['secureValue'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
