// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_notebook_workspace_args_doc}
/// The set of arguments for NotebookWorkspace.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_notebook_workspace_args_doc}
class const NotebookWorkspaceArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// The name of the notebook workspace resource.
  final pulumi.Input<String?>? notebookWorkspaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'notebookWorkspaceName': ?notebookWorkspaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      notebookWorkspaceName: pulumi.decodeOptionalInput(
        map['notebookWorkspaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
