// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_event_hub_data_connection_args_doc}
/// The set of arguments for EventHubDataConnection.
/// {@endtemplate}
/// {@macro pulumi_synapse_event_hub_data_connection_args_doc}
class const EventHubDataConnectionArgs({
  /// The event hub messages compression type
  final pulumi.Input<dynamic>? compression,

  /// The event hub consumer group.
  required final pulumi.Input<String> consumerGroup,

  /// The name of the data connection.
  final pulumi.Input<String?>? dataConnectionName,

  /// The data format of the message. Optionally the data format can be added to each message.
  final pulumi.Input<dynamic>? dataFormat,

  /// The name of the database in the Kusto pool.
  required final pulumi.Input<String> databaseName,

  /// The resource ID of the event hub to be used to create a data connection.
  required final pulumi.Input<String> eventHubResourceId,

  /// System properties of the event hub
  final pulumi.Input<List<String>?>? eventSystemProperties,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'EventHub'.
  required final pulumi.Input<String> kind,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The resource ID of a managed identity (system or user assigned) to be used to authenticate with event hub.
  final pulumi.Input<String?>? managedIdentityResourceId,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final pulumi.Input<String?>? tableName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': ?compression,
      'consumerGroup': consumerGroup,
      'dataConnectionName': ?dataConnectionName,
      'dataFormat': ?dataFormat,
      'databaseName': databaseName,
      'eventHubResourceId': eventHubResourceId,
      'eventSystemProperties': ?eventSystemProperties,
      'kind': kind,
      'kustoPoolName': kustoPoolName,
      'location': ?location,
      'managedIdentityResourceId': ?managedIdentityResourceId,
      'mappingRuleName': ?mappingRuleName,
      'resourceGroupName': resourceGroupName,
      'tableName': ?tableName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalInput(
        map['compression'],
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
      eventSystemProperties: pulumi.decodeOptionalInput(
        map['eventSystemProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      managedIdentityResourceId: pulumi.decodeOptionalInput(
        map['managedIdentityResourceId'],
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
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
