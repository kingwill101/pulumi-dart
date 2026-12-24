// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventHubConnection.
class const GetEventHubConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The event hub consumer group.
  final String? consumerGroup,

  /// The data format of the message. Optionally the data format can be added to each message.
  final String? dataFormat,

  /// The resource ID of the event hub to be used to create a data connection.
  final String? eventHubResourceId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Resource location.
  final String? location,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final String? mappingRuleName,

  /// The name of the resource
  final String? name,

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final String? tableName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'consumerGroup': ?consumerGroup,
      'dataFormat': ?dataFormat,
      'eventHubResourceId': ?eventHubResourceId,
      'id': ?id,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'tableName': ?tableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      consumerGroup: pulumi.decodeOptional(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptional(map['dataFormat'], pulumi.decodeString),
      eventHubResourceId: pulumi.decodeOptional(
        map['eventHubResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mappingRuleName: pulumi.decodeOptional(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
