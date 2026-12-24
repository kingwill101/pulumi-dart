// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_variable_value_args_doc}
/// Arguments for getVariableValue.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_variable_value_args_doc}
class const GetVariableValueArgs({
  /// The name of the variable to operate on.
  required final pulumi.Input<String> variableName,

  /// The name of the variable value to operate on.
  required final pulumi.Input<String> variableValueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variableName': variableName,
      'variableValueName': variableValueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
      variableValueName: pulumi.decodeInput(
        map['variableValueName'],
        pulumi.decodeString,
      ),
    );
  }
}
