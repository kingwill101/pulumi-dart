// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_list_policy_set_definition_version_all_at_management_group_args_doc}
/// Arguments for listPolicySetDefinitionVersionAllAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_list_policy_set_definition_version_all_at_management_group_args_doc}
class const ListPolicySetDefinitionVersionAllAtManagementGroupArgs({
  /// The name of the management group. The name is case insensitive.
  required final pulumi.Input<String> managementGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managementGroupName': managementGroupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupName: pulumi.decodeInput(
        map['managementGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
