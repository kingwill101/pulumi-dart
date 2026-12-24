// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_connection_rai_blocklist_item_args_doc}
/// Arguments for getConnectionRaiBlocklistItem.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_connection_rai_blocklist_item_args_doc}
class const GetConnectionRaiBlocklistItemArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// Name of the RaiBlocklist Item
  required final pulumi.Input<String> raiBlocklistItemName,

  /// The name of the RaiBlocklist.
  required final pulumi.Input<String> raiBlocklistName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'raiBlocklistItemName': raiBlocklistItemName,
      'raiBlocklistName': raiBlocklistName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      raiBlocklistItemName: pulumi.decodeInput(
        map['raiBlocklistItemName'],
        pulumi.decodeString,
      ),
      raiBlocklistName: pulumi.decodeInput(
        map['raiBlocklistName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
