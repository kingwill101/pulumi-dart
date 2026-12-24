// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The custom setup of setting environment variable.
class const EnvironmentVariableSetupResponse({
  /// The type of custom setup.
  /// Expected value is 'EnvironmentVariableSetup'.
  required final pulumi.Input<String> type,

  /// The name of the environment variable.
  required final pulumi.Input<String> variableName,

  /// The value of the environment variable.
  required final pulumi.Input<String> variableValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'variableName': variableName,
      'variableValue': variableValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
      variableValue: pulumi.decodeInput(
        map['variableValue'],
        pulumi.decodeString,
      ),
    );
  }
}
