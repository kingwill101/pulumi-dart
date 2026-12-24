// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSuppressionList.
class const GetSuppressionListResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The date the resource was created.
  final String? createdTimeStamp,

  /// The location where the SuppressionListAddress data is stored at rest. This value is inherited from the parent Domains resource.
  final String? dataLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The date the resource was last updated.
  final String? lastUpdatedTimeStamp,

  /// The name of the suppression list. This value must match one of the valid sender usernames of the sending domain.
  final String? listName,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdTimeStamp': ?createdTimeStamp,
      'dataLocation': ?dataLocation,
      'id': ?id,
      'lastUpdatedTimeStamp': ?lastUpdatedTimeStamp,
      'listName': ?listName,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTimeStamp: pulumi.decodeOptional(
        map['createdTimeStamp'],
        pulumi.decodeString,
      ),
      dataLocation: pulumi.decodeOptional(
        map['dataLocation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedTimeStamp: pulumi.decodeOptional(
        map['lastUpdatedTimeStamp'],
        pulumi.decodeString,
      ),
      listName: pulumi.decodeOptional(map['listName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
