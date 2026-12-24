// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_variable_column.dart';

/// {@template pulumi_authorization_variable_at_management_group_args_doc}
/// The set of arguments for VariableAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_variable_at_management_group_args_doc}
class const VariableAtManagementGroupArgs({
  /// Variable column definitions.
  required final pulumi.Input<List<PolicyVariableColumn>> columns,

  /// The ID of the management group.
  required final pulumi.Input<String> managementGroupId,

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
      'managementGroupId': managementGroupId,
      'variableName': ?variableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, PolicyVariableColumn.fromMap),
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      variableName: pulumi.decodeOptionalInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
