// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventHubDataConnection.
class GetEventHubDataConnectionResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The event hub messages compression type
  final String? compression;

  /// The event hub consumer group.
  final String? consumerGroup;

  /// The data format of the message. Optionally the data format can be added to each message.
  final String? dataFormat;

  /// Indication for database routing information from the data connection, by default only database routing information is allowed
  final String? databaseRouting;

  /// The resource ID of the event hub to be used to create a data connection.
  final String? eventHubResourceId;

  /// System properties of the event hub
  final List<String>? eventSystemProperties;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Kind of the endpoint for the data connection
  /// Expected value is 'EventHub'.
  final String? kind;

  /// Resource location.
  final String? location;

  /// The object ID of the managedIdentityResourceId
  final String? managedIdentityObjectId;

  /// The resource ID of a managed identity (system or user assigned) to be used to authenticate with event hub.
  final String? managedIdentityResourceId;

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final String? mappingRuleName;

  /// The name of the resource
  final String? name;

  /// The provisioned state of the resource.
  final String? provisioningState;

  /// When defined, the data connection retrieves existing Event hub events created since the Retrieval start date. It can only retrieve events retained by the Event hub, based on its retention period.
  final String? retrievalStartDate;

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final String? tableName;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetEventHubDataConnectionResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [compression] The event hub messages compression type
  /// [consumerGroup] The event hub consumer group.
  /// [dataFormat] The data format of the message. Optionally the data format can be added to each message.
  /// [databaseRouting] Indication for database routing information from the data connection, by default only database routing information is allowed
  /// [eventHubResourceId] The resource ID of the event hub to be used to create a data connection.
  /// [eventSystemProperties] System properties of the event hub
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [kind] Kind of the endpoint for the data connection
  /// [location] Resource location.
  /// [managedIdentityObjectId] The object ID of the managedIdentityResourceId
  /// [managedIdentityResourceId] The resource ID of a managed identity (system or user assigned) to be used to authenticate with event hub.
  /// [mappingRuleName] The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  /// [name] The name of the resource
  /// [provisioningState] The provisioned state of the resource.
  /// [retrievalStartDate] When defined, the data connection retrieves existing Event hub events created since the Retrieval start date. It can only retrieve events retained by the Event hub, based on its retention period.
  /// [tableName] The table where the data should be ingested. Optionally the table information can be added to each message.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.compression,
    this.consumerGroup,
    this.dataFormat,
    String? databaseRouting,
    this.eventHubResourceId,
    this.eventSystemProperties,
    this.id,
    this.kind,
    this.location,
    this.managedIdentityObjectId,
    this.managedIdentityResourceId,
    this.mappingRuleName,
    this.name,
    this.provisioningState,
    this.retrievalStartDate,
    this.tableName,
    this.type,
  }) : databaseRouting = databaseRouting ?? 'Single';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'compression': ?compression,
      'consumerGroup': ?consumerGroup,
      'dataFormat': ?dataFormat,
      'databaseRouting': ?databaseRouting,
      'eventHubResourceId': ?eventHubResourceId,
      'eventSystemProperties': ?eventSystemProperties,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'managedIdentityObjectId': ?managedIdentityObjectId,
      'managedIdentityResourceId': ?managedIdentityResourceId,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'retrievalStartDate': ?retrievalStartDate,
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
      compression: pulumi.decodeOptional(
        map['compression'],
        pulumi.decodeString,
      ),
      consumerGroup: pulumi.decodeOptional(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptional(map['dataFormat'], pulumi.decodeString),
      databaseRouting: pulumi.decodeOptional(
        map['databaseRouting'],
        pulumi.decodeString,
      ),
      eventHubResourceId: pulumi.decodeOptional(
        map['eventHubResourceId'],
        pulumi.decodeString,
      ),
      eventSystemProperties: pulumi.decodeOptional(
        map['eventSystemProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedIdentityObjectId: pulumi.decodeOptional(
        map['managedIdentityObjectId'],
        pulumi.decodeString,
      ),
      managedIdentityResourceId: pulumi.decodeOptional(
        map['managedIdentityResourceId'],
        pulumi.decodeString,
      ),
      mappingRuleName: pulumi.decodeOptional(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retrievalStartDate: pulumi.decodeOptional(
        map['retrievalStartDate'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
