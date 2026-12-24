// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getIotHubDataConnection.
class const GetIotHubDataConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The iot hub consumer group.
  final String? consumerGroup,

  /// The data format of the message. Optionally the data format can be added to each message.
  final String? dataFormat,

  /// System properties of the iot hub
  final List<String>? eventSystemProperties,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The resource ID of the Iot hub to be used to create a data connection.
  final String? iotHubResourceId,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'IotHub'.
  final String? kind,

  /// Resource location.
  final String? location,

  /// The mapping rule to be used to ingest the data. Optionally the mapping information can be added to each message.
  final String? mappingRuleName,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// The name of the share access policy
  final String? sharedAccessPolicyName,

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
      'consumerGroup': ?consumerGroup,
      'dataFormat': ?dataFormat,
      'eventSystemProperties': ?eventSystemProperties,
      'id': ?id,
      'iotHubResourceId': ?iotHubResourceId,
      'kind': ?kind,
      'location': ?location,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sharedAccessPolicyName': ?sharedAccessPolicyName,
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
      consumerGroup: pulumi.decodeOptional(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptional(map['dataFormat'], pulumi.decodeString),
      eventSystemProperties: pulumi.decodeOptional(
        map['eventSystemProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iotHubResourceId: pulumi.decodeOptional(
        map['iotHubResourceId'],
        pulumi.decodeString,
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
      sharedAccessPolicyName: pulumi.decodeOptional(
        map['sharedAccessPolicyName'],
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
