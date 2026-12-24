// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getJobDefinition.
class const GetJobDefinitionResult({
  /// Name of the Agent to assign for new Job Runs of this Job Definition.
  final String? agentName,

  /// Fully qualified resource id of the Agent to assign for new Job Runs of this Job Definition.
  final String? agentResourceId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Strategy to use for copy.
  final String? copyMode,

  /// A description for the Job Definition. OnPremToCloud is for migrating data from on-premises to cloud. CloudToCloud is for migrating data between cloud to cloud.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the Job Run in a non-terminal state, if exists.
  final String? latestJobRunName,

  /// The fully qualified resource ID of the Job Run in a non-terminal state, if exists.
  final String? latestJobRunResourceId,

  /// The current status of the Job Run in a non-terminal state, if exists.
  final String? latestJobRunStatus,

  /// The name of the resource
  final String? name,

  /// The provisioning state of this resource.
  final String? provisioningState,

  /// The name of the source Endpoint.
  final String? sourceName,

  /// Fully qualified resource ID of the source Endpoint.
  final String? sourceResourceId,

  /// The subpath to use when reading from the source Endpoint.
  final String? sourceSubpath,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The name of the target Endpoint.
  final String? targetName,

  /// Fully qualified resource ID of the target Endpoint.
  final String? targetResourceId,

  /// The subpath to use when writing to the target Endpoint.
  final String? targetSubpath,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': ?agentName,
      'agentResourceId': ?agentResourceId,
      'azureApiVersion': ?azureApiVersion,
      'copyMode': ?copyMode,
      'description': ?description,
      'id': ?id,
      'latestJobRunName': ?latestJobRunName,
      'latestJobRunResourceId': ?latestJobRunResourceId,
      'latestJobRunStatus': ?latestJobRunStatus,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceName': ?sourceName,
      'sourceResourceId': ?sourceResourceId,
      'sourceSubpath': ?sourceSubpath,
      'systemData': ?systemData?.toMap(),
      'targetName': ?targetName,
      'targetResourceId': ?targetResourceId,
      'targetSubpath': ?targetSubpath,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeOptional(map['agentName'], pulumi.decodeString),
      agentResourceId: pulumi.decodeOptional(
        map['agentResourceId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      copyMode: pulumi.decodeOptional(map['copyMode'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestJobRunName: pulumi.decodeOptional(
        map['latestJobRunName'],
        pulumi.decodeString,
      ),
      latestJobRunResourceId: pulumi.decodeOptional(
        map['latestJobRunResourceId'],
        pulumi.decodeString,
      ),
      latestJobRunStatus: pulumi.decodeOptional(
        map['latestJobRunStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeOptional(map['sourceName'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceSubpath: pulumi.decodeOptional(
        map['sourceSubpath'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetName: pulumi.decodeOptional(map['targetName'], pulumi.decodeString),
      targetResourceId: pulumi.decodeOptional(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      targetSubpath: pulumi.decodeOptional(
        map['targetSubpath'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
