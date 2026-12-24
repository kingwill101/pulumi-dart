// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_variable_value_column_value.dart';

/// {@template pulumi_authorization_variable_value_args_doc}
/// The set of arguments for VariableValue.
/// {@endtemplate}
/// {@macro pulumi_authorization_variable_value_args_doc}
class const VariableValueArgs({
  /// Variable value column value array.
  required final pulumi.Input<List<PolicyVariableValueColumnValue>> values,

  /// The name of the variable to operate on.
  required final pulumi.Input<String> variableName,

  /// The name of the variable value to operate on.
  final pulumi.Input<String?>? variableValueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          pulumi.Input.mapInputValue<
            List<PolicyVariableValueColumnValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyVariableValueColumnValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'variableName': variableName,
      'variableValueName': ?variableValueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyVariableValueColumnValue.fromMap,
        ),
      ),
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
      variableValueName: pulumi.decodeOptionalInput(
        map['variableValueName'],
        pulumi.decodeString,
      ),
    );
  }
}
