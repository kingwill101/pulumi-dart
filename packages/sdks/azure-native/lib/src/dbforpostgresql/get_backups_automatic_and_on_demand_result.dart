// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getBackupsAutomaticAndOnDemand.
class const GetBackupsAutomaticAndOnDemandResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Type of backup.
  final String? backupType,

  /// Time(ISO8601 format) at which the backup was completed.
  final String? completedTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Source of the backup.
  final String? source,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backupType': ?backupType,
      'completedTime': ?completedTime,
      'id': ?id,
      'name': ?name,
      'source': ?source,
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
      backupType: pulumi.decodeOptional(map['backupType'], pulumi.decodeString),
      completedTime: pulumi.decodeOptional(
        map['completedTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
