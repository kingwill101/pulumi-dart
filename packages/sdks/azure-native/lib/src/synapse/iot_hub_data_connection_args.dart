// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_iot_hub_data_connection_args_doc}
/// The set of arguments for IotHubDataConnection.
/// {@endtemplate}
/// {@macro pulumi_synapse_iot_hub_data_connection_args_doc}
class const IotHubDataConnectionArgs({
  /// The iot hub consumer group.
  required final pulumi.Input<String> consumerGroup,

  /// The name of the data connection.
  final pulumi.Input<String?>? dataConnectionName,

  /// The data format of the message. Optionally the data format can be added to each message.
  final pulumi.Input<dynamic>? dataFormat,

  /// The name of the database in the Kusto pool.
  required final pulumi.Input<String> databaseName,

  /// System properties of the iot hub
  final pulumi.Input<List<String>?>? eventSystemProperties,

  /// The resource ID of the Iot hub to be used to create a data connection.
  required final pulumi.Input<String> iotHubResourceId,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'IotHub'.
  required final pulumi.Input<String> kind,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share access policy
  required final pulumi.Input<String> sharedAccessPolicyName,

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final pulumi.Input<String?>? tableName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroup': consumerGroup,
      'dataConnectionName': ?dataConnectionName,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'eventSystemProperties': ?eventSystemProperties,
      'iotHubResourceId': iotHubResourceId,
      'kind': kind,
      'kustoPoolName': kustoPoolName,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'resourceGroupName': resourceGroupName,
      'sharedAccessPolicyName': sharedAccessPolicyName,
      'tableName': ?tableName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      eventSystemProperties: pulumi.decodeOptionalInput(
        map['eventSystemProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iotHubResourceId: pulumi.decodeInput(
        map['iotHubResourceId'],
        pulumi.decodeString,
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
      sharedAccessPolicyName: pulumi.decodeInput(
        map['sharedAccessPolicyName'],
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
