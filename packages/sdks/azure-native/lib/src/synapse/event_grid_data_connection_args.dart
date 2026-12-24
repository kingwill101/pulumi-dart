// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_event_grid_data_connection_args_doc}
/// The set of arguments for EventGridDataConnection.
/// {@endtemplate}
/// {@macro pulumi_synapse_event_grid_data_connection_args_doc}
class const EventGridDataConnectionArgs({
  /// The name of blob storage event type to process.
  final pulumi.Input<dynamic>? blobStorageEventType,

  /// The event hub consumer group.
  required final pulumi.Input<String> consumerGroup,

  /// The name of the data connection.
  final pulumi.Input<String?>? dataConnectionName,

  /// The data format of the message. Optionally the data format can be added to each message.
  final pulumi.Input<dynamic>? dataFormat,

  /// The name of the database in the Kusto pool.
  required final pulumi.Input<String> databaseName,

  /// The resource ID where the event grid is configured to send events.
  required final pulumi.Input<String> eventHubResourceId,

  /// A Boolean value that, if set to true, indicates that ingestion should ignore the first record of every file
  final pulumi.Input<bool?>? ignoreFirstRecord,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'EventGrid'.
  required final pulumi.Input<String> kind,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource ID of the storage account where the data resides.
  required final pulumi.Input<String> storageAccountResourceId,

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final pulumi.Input<String?>? tableName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobStorageEventType': ?blobStorageEventType,
      'consumerGroup': consumerGroup,
      'dataConnectionName': ?dataConnectionName,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'eventHubResourceId': eventHubResourceId,
      'ignoreFirstRecord': ?ignoreFirstRecord,
      'kind': kind,
      'kustoPoolName': kustoPoolName,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'resourceGroupName': resourceGroupName,
      'storageAccountResourceId': storageAccountResourceId,
      'tableName': ?tableName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobStorageEventType: pulumi.decodeOptionalInput(
        map['blobStorageEventType'],
        (value) => value,
      ),
      consumerGroup: pulumi.decodeInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      dataConnectionName: pulumi.decodeOptionalInput(
        map['dataConnectionName'],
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
      eventHubResourceId: pulumi.decodeInput(
        map['eventHubResourceId'],
        pulumi.decodeString,
      ),
      ignoreFirstRecord: pulumi.decodeOptionalInput(
        map['ignoreFirstRecord'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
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
      storageAccountResourceId: pulumi.decodeInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
