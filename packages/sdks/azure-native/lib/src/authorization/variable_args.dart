// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_variable_column.dart';

/// {@template pulumi_authorization_variable_args_doc}
/// The set of arguments for Variable.
/// {@endtemplate}
/// {@macro pulumi_authorization_variable_args_doc}
class const VariableArgs({
  /// Variable column definitions.
  required final pulumi.Input<List<PolicyVariableColumn>> columns,

  /// The name of the variable to operate on.
  final pulumi.Input<String?>? variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<PolicyVariableColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyVariableColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'variableName': ?variableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, PolicyVariableColumn.fromMap),
      ),
      variableName: pulumi.decodeOptionalInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
