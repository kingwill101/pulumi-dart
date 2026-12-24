// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_event_grid_data_connection_event_grid_data_connection_args_doc}
/// The set of arguments for EventGridDataConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_event_grid_data_connection_event_grid_data_connection_args_doc}
class const EventGridDataConnectionArgs({
  /// Specifies the blob storage event type that needs to be processed. Possible Values are `Microsoft.Storage.BlobCreated` and `Microsoft.Storage.BlobRenamed`. Defaults to `Microsoft.Storage.BlobCreated`.
  final pulumi.Input<String?>? blobStorageEventType,

  /// Specifies the name of the Kusto Cluster this data connection will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterName,

  /// Specifies the data format of the EventHub messages. Allowed values: `APACHEAVRO`, `AVRO`, `CSV`, `JSON`, `MULTIJSON`, `ORC`, `PARQUET`, `PSV`, `RAW`, `SCSV`, `SINGLEJSON`, `SOHSV`, `TSV`, `TSVE`, `TXT` and `W3CLOGFILE`.
  final pulumi.Input<String?>? dataFormat,

  /// Specifies the name of the Kusto Database this data connection will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// Indication for database routing information from the data connection, by default only database routing information is allowed. Allowed values: `Single`, `Multi`. Changing this forces a new resource to be created. Defaults to `Single`.
  final pulumi.Input<String?>? databaseRoutingType,

  /// The resource ID of the event grid that is subscribed to the storage account events.
  final pulumi.Input<String?>? eventgridEventSubscriptionId,
  final pulumi.Input<String?>? eventgridResourceId,

  /// Specifies the Event Hub consumer group this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubConsumerGroupName,

  /// Specifies the resource id of the Event Hub this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubId,

  /// The location where the Kusto Database should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Empty for non-managed identity based data connection. For system assigned identity, provide cluster resource Id. For user assigned identity (UAI) provide the UAI resource Id.
  final pulumi.Input<String?>? managedIdentityId,
  final pulumi.Input<String?>? managedIdentityResourceId,

  /// Specifies the mapping rule used for the message ingestion. Mapping rule must exist before resource is created.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the Kusto Event Grid Data Connection to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Resource Group where the Kusto Database should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// is the first record of every file ignored? Defaults to `false`.
  final pulumi.Input<bool?>? skipFirstRecord,

  /// Specifies the resource id of the Storage Account this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,

  /// Specifies the target table name used for the message ingestion. Table must exist before resource is created.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobStorageEventType': ?blobStorageEventType,
      'clusterName': clusterName,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'databaseRoutingType': ?databaseRoutingType,
      'eventgridEventSubscriptionId': ?eventgridEventSubscriptionId,
      'eventgridResourceId': ?eventgridResourceId,
      'eventhubConsumerGroupName': eventhubConsumerGroupName,
      'eventhubId': eventhubId,
      'location': ?location,
      'managedIdentityId': ?managedIdentityId,
      'managedIdentityResourceId': ?managedIdentityResourceId,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'skipFirstRecord': ?skipFirstRecord,
      'storageAccountId': storageAccountId,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobStorageEventType: pulumi.decodeOptionalInput(
        map['blobStorageEventType'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseRoutingType: pulumi.decodeOptionalInput(
        map['databaseRoutingType'],
        pulumi.decodeString,
      ),
      eventgridEventSubscriptionId: pulumi.decodeOptionalInput(
        map['eventgridEventSubscriptionId'],
        pulumi.decodeString,
      ),
      eventgridResourceId: pulumi.decodeOptionalInput(
        map['eventgridResourceId'],
        pulumi.decodeString,
      ),
      eventhubConsumerGroupName: pulumi.decodeInput(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      eventhubId: pulumi.decodeInput(map['eventhubId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedIdentityId: pulumi.decodeOptionalInput(
        map['managedIdentityId'],
        pulumi.decodeString,
      ),
      managedIdentityResourceId: pulumi.decodeOptionalInput(
        map['managedIdentityResourceId'],
        pulumi.decodeString,
      ),
      mappingRuleName: pulumi.decodeOptionalInput(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipFirstRecord: pulumi.decodeOptionalInput(
        map['skipFirstRecord'],
        pulumi.decodeBool,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
