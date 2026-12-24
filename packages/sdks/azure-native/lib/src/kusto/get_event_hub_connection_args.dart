// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_get_event_hub_connection_args_doc}
/// Arguments for getEventHubConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_get_event_hub_connection_args_doc}
class const GetEventHubConnectionArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the database in the Kusto cluster.
  required final pulumi.Input<String> databaseName,

  /// The name of the event hub connection.
  required final pulumi.Input<String> eventHubConnectionName,

  /// The name of the resource group containing the Kusto cluster.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'databaseName': databaseName,
      'eventHubConnectionName': eventHubConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      eventHubConnectionName: pulumi.decodeInput(
        map['eventHubConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
