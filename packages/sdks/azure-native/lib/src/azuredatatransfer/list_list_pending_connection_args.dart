// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_list_list_pending_connection_args_doc}
/// Arguments for listListPendingConnection.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_list_list_pending_connection_args_doc}
class const ListListPendingConnectionArgs({
  /// The name for the connection that is to be requested.
  required final pulumi.Input<String> connectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
