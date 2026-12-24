// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_event_hub_connection_args_doc}
/// The set of arguments for EventHubConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_event_hub_connection_args_doc}
class const EventHubConnectionArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The event hub consumer group.
  required final pulumi.Input<String> consumerGroup,

  /// The data format of the message. Optionally the data format can be added to each message.
  final pulumi.Input<dynamic>? dataFormat,

  /// The name of the database in the Kusto cluster.
  required final pulumi.Input<String> databaseName,

  /// The name of the event hub connection.
  final pulumi.Input<String?>? eventHubConnectionName,

  /// The resource ID of the event hub to be used to create a data connection.
  required final pulumi.Input<String> eventHubResourceId,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the resource group containing the Kusto cluster.
  required final pulumi.Input<String> resourceGroupName,

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'consumerGroup': consumerGroup,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'eventHubConnectionName': ?eventHubConnectionName,
      'eventHubResourceId': eventHubResourceId,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'resourceGroupName': resourceGroupName,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      consumerGroup: pulumi.decodeInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        (value) => value,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      eventHubConnectionName: pulumi.decodeOptionalInput(
        map['eventHubConnectionName'],
        pulumi.decodeString,
      ),
      eventHubResourceId: pulumi.decodeInput(
        map['eventHubResourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mappingRuleName: pulumi.decodeOptionalInput(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
