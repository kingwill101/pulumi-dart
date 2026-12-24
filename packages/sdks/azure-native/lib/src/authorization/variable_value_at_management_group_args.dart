// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_variable_value_column_value.dart';

/// {@template pulumi_authorization_variable_value_at_management_group_args_doc}
/// The set of arguments for VariableValueAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_variable_value_at_management_group_args_doc}
class const VariableValueAtManagementGroupArgs({
  /// The ID of the management group.
  required final pulumi.Input<String> managementGroupId,

  /// Variable value column value array.
  required final pulumi.Input<List<PolicyVariableValueColumnValue>> values,

  /// The name of the variable to operate on.
  required final pulumi.Input<String> variableName,

  /// The name of the variable value to operate on.
  final pulumi.Input<String?>? variableValueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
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
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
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
