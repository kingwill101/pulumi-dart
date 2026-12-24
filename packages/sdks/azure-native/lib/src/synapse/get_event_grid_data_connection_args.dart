// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_event_grid_data_connection_args_doc}
/// Arguments for getEventGridDataConnection.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_event_grid_data_connection_args_doc}
class const GetEventGridDataConnectionArgs({
  /// The name of the data connection.
  required final pulumi.Input<String> dataConnectionName,

  /// The name of the database in the Kusto pool.
  required final pulumi.Input<String> databaseName,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectionName': dataConnectionName,
      'databaseName': databaseName,
      'kustoPoolName': kustoPoolName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectionName: pulumi.decodeInput(
        map['dataConnectionName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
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
