// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_variable_at_management_group_args_doc}
/// Arguments for getVariableAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_variable_at_management_group_args_doc}
class const GetVariableAtManagementGroupArgs({
  /// The ID of the management group.
  required final pulumi.Input<String> managementGroupId,

  /// The name of the variable to operate on.
  required final pulumi.Input<String> variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'variableName': variableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
