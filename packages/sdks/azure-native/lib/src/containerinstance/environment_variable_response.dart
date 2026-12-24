// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The environment variable to set within the container instance.
class const EnvironmentVariableResponse({
  /// The name of the environment variable.
  required final pulumi.Input<String> name,

  /// The value of the secure environment variable.
  final pulumi.Input<String?>? secureValue,

  /// The reference of the secure environment variable.
  final pulumi.Input<String?>? secureValueReference,

  /// The value of the environment variable.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secureValue': ?secureValue,
      'secureValueReference': ?secureValueReference,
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
      secureValueReference: pulumi.decodeOptionalInput(
        map['secureValueReference'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
