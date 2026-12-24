// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_powerbi_list_workspace_collection_access_keys_args_doc}
/// Arguments for listWorkspaceCollectionAccessKeys.
/// {@endtemplate}
/// {@macro pulumi_powerbi_list_workspace_collection_access_keys_args_doc}
class const ListWorkspaceCollectionAccessKeysArgs({
  /// Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Power BI Embedded Workspace Collection name
  required final pulumi.Input<String> workspaceCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'workspaceCollectionName': workspaceCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceCollectionName: pulumi.decodeInput(
        map['workspaceCollectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
