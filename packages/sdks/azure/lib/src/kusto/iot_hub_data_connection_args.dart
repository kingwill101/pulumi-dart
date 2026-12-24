// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_iot_hub_data_connection_iot_hub_data_connection_args_doc}
/// The set of arguments for IotHubDataConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_iot_hub_data_connection_iot_hub_data_connection_args_doc}
class const IotHubDataConnectionArgs({
  /// Specifies the name of the Kusto Cluster this data connection will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterName,

  /// Specifies the IotHub consumer group this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> consumerGroup,

  /// Specifies the data format of the IoTHub messages. Allowed values: `APACHEAVRO`, `AVRO`, `CSV`, `JSON`, `MULTIJSON`, `ORC`, `PARQUET`, `PSV`, `RAW`, `SCSV`, `SINGLEJSON`, `SOHSV`, `TSV`, `TSVE`, `TXT` and `W3CLOGFILE`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dataFormat,

  /// Specifies the name of the Kusto Database this data connection will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// Indication for database routing information from the data connection, by default only database routing information is allowed. Allowed values: `Single`, `Multi`. Changing this forces a new resource to be created. Defaults to `Single`.
  final pulumi.Input<String?>? databaseRoutingType,

  /// Specifies the System Properties that each IoT Hub message should contain. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? eventSystemProperties,

  /// Specifies the resource id of the IotHub this data connection will use for ingestion. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubId,

  /// The location where the Kusto Database should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the mapping rule used for the message ingestion. Mapping rule must exist before resource is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the Kusto IotHub Data Connection to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Resource Group where the Kusto Database should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the date after which data should be retrieved from IoT Hub. When defined, the data connection retrieves existing events created since the specified retrieval start date. It can only retrieve events retained by the IoT Hub, based on its retention period. The value should be in RFC3339 format (e.g., `2023-06-26T12:00:00Z`).
  final pulumi.Input<String?>? retrievalStartDate,

  /// Specifies the IotHub Shared Access Policy this data connection will use for ingestion, which must have read permission. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sharedAccessPolicyName,

  /// Specifies the target table name used for the message ingestion. Table must exist before resource is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'consumerGroup': consumerGroup,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'databaseRoutingType': ?databaseRoutingType,
      'eventSystemProperties': ?eventSystemProperties,
      'iothubId': iothubId,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'retrievalStartDate': ?retrievalStartDate,
      'sharedAccessPolicyName': sharedAccessPolicyName,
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
      iothubId: pulumi.decodeInput(map['iothubId'], pulumi.decodeString),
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
      sharedAccessPolicyName: pulumi.decodeInput(
        map['sharedAccessPolicyName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
