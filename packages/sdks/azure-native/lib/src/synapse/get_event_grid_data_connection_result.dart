// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getEventGridDataConnection.
class const GetEventGridDataConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name of blob storage event type to process.
  final String? blobStorageEventType,

  /// The event hub consumer group.
  final String? consumerGroup,

  /// The data format of the message. Optionally the data format can be added to each message.
  final String? dataFormat,

  /// The resource ID where the event grid is configured to send events.
  final String? eventHubResourceId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// A Boolean value that, if set to true, indicates that ingestion should ignore the first record of every file
  final bool? ignoreFirstRecord,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'EventGrid'.
  final String? kind,

  /// Resource location.
  final String? location,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final String? mappingRuleName,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// The resource ID of the storage account where the data resides.
  final String? storageAccountResourceId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The table where the data should be ingested. Optionally the table information can be added to each message.
  final String? tableName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'blobStorageEventType': ?blobStorageEventType,
      'consumerGroup': ?consumerGroup,
      'dataFormat': ?dataFormat,
      'eventHubResourceId': ?eventHubResourceId,
      'id': ?id,
      'ignoreFirstRecord': ?ignoreFirstRecord,
      'kind': ?kind,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'storageAccountResourceId': ?storageAccountResourceId,
      'systemData': ?systemData?.toMap(),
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
      blobStorageEventType: pulumi.decodeOptional(
        map['blobStorageEventType'],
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
      ignoreFirstRecord: pulumi.decodeOptional(
        map['ignoreFirstRecord'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mappingRuleName: pulumi.decodeOptional(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptional(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
