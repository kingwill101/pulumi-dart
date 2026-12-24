// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_get_workspace_table_get_workspace_table_args_doc}
/// Arguments for getWorkspaceTable.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_get_workspace_table_get_workspace_table_args_doc}
class const GetWorkspaceTableArgs({
  /// The name of this Log Analytics Workspace Table.
  required final pulumi.Input<String> name,

  /// The ID of the Log Analytics Workspace the table belongs to.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'workspaceId': workspaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
