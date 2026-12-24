// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_eventhub_data_connection_eventhub_data_connection_args_doc}
/// The set of arguments for EventhubDataConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_eventhub_data_connection_eventhub_data_connection_args_doc}
class const EventhubDataConnectionArgs({
  /// Specifies the name of the Kusto Cluster this data connection will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterName,

  /// Specifies compression type for the connection. Allowed values: `GZip` and `None`. Defaults to `None`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? compression,

  /// Specifies the EventHub consumer group this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> consumerGroup,

  /// Specifies the data format of the EventHub messages. Allowed values: `APACHEAVRO`, `AVRO`, `CSV`, `JSON`, `MULTIJSON`, `ORC`, `PARQUET`, `PSV`, `RAW`, `SCSV`, `SINGLEJSON`, `SOHSV`, `TSVE`, `TSV`, `TXT`, and `W3CLOGFILE`.
  final pulumi.Input<String?>? dataFormat,

  /// Specifies the name of the Kusto Database this data connection will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// Indication for database routing information from the data connection, by default only database routing information is allowed. Allowed values: `Single`, `Multi`. Changing this forces a new resource to be created. Defaults to `Single`.
  final pulumi.Input<String?>? databaseRoutingType,

  /// Specifies a list of system properties for the Event Hub.
  final pulumi.Input<List<String>?>? eventSystemProperties,

  /// Specifies the resource id of the EventHub this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubId,

  /// The resource ID of a managed identity (system or user assigned) to be used to authenticate with event hub.
  final pulumi.Input<String?>? identityId,

  /// The location where the Kusto Database should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the mapping rule used for the message ingestion. Mapping rule must exist before resource is created.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the Kusto EventHub Data Connection to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Resource Group where the Kusto Database should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the date after which data should be retrieved from Event Hub. When defined, the data connection retrieves existing events created since the specified retrieval start date. It can only retrieve events retained by the Event Hub, based on its retention period. The value should be in RFC3339 format (e.g., `2023-06-26T12:00:00Z`).
  final pulumi.Input<String?>? retrievalStartDate,

  /// Specifies the target table name used for the message ingestion. Table must exist before resource is created.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'compression': ?compression,
      'consumerGroup': consumerGroup,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'databaseRoutingType': ?databaseRoutingType,
      'eventSystemProperties': ?eventSystemProperties,
      'eventhubId': eventhubId,
      'identityId': ?identityId,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'retrievalStartDate': ?retrievalStartDate,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      consumerGroup: pulumi.decodeInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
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
      eventSystemProperties: pulumi.decodeOptionalInput(
        map['eventSystemProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eventhubId: pulumi.decodeInput(map['eventhubId'], pulumi.decodeString),
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retrievalStartDate: pulumi.decodeOptionalInput(
        map['retrievalStartDate'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
