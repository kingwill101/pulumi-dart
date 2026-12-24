// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getEdgeActionExecutionFilter.
class const GetEdgeActionExecutionFilterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Custom Header Key associated with the execution filter
  final String? executionFilterIdentifierHeaderName,

  /// Custom Header Value associated with the execution filter
  final String? executionFilterIdentifierHeaderValue,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The last update time in UTC for the execution filter
  final String? lastUpdateTime,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The referenced versionId of the edgeaction version
  final String? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'executionFilterIdentifierHeaderName':
          ?executionFilterIdentifierHeaderName,
      'executionFilterIdentifierHeaderValue':
          ?executionFilterIdentifierHeaderValue,
      'id': ?id,
      'lastUpdateTime': ?lastUpdateTime,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      executionFilterIdentifierHeaderName: pulumi.decodeOptional(
        map['executionFilterIdentifierHeaderName'],
        pulumi.decodeString,
      ),
      executionFilterIdentifierHeaderValue: pulumi.decodeOptional(
        map['executionFilterIdentifierHeaderValue'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdateTime: pulumi.decodeOptional(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
    );
  }
}
