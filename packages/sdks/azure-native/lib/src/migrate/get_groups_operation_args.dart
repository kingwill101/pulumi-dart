// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_groups_operation_args_doc}
/// Arguments for getGroupsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_groups_operation_args_doc}
class const GetGroupsOperationArgs({
  /// Group ARM name
  required final pulumi.Input<String> groupName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
