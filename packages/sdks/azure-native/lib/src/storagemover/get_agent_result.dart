// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_properties_error_details_response.dart';
import 'system_data_response.dart';
import 'upload_limit_schedule_response.dart';

/// Result data returned by getAgent.
class const GetAgentResult({
  /// The Agent status.
  final String? agentStatus,

  /// The Agent version.
  final String? agentVersion,

  /// The fully qualified resource ID of the Hybrid Compute resource for the Agent.
  final String? arcResourceId,

  /// The VM UUID of the Hybrid Compute resource for the Agent.
  final String? arcVmUuid,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description for the Agent.
  final String? description,
  final AgentPropertiesErrorDetailsResponse? errorDetails,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The last updated time of the Agent status.
  final String? lastStatusUpdate,

  /// Local IP address reported by the Agent.
  final String? localIPAddress,

  /// Available memory reported by the Agent, in MB.
  final double? memoryInMB,

  /// The name of the resource
  final String? name,

  /// Available compute cores reported by the Agent.
  final double? numberOfCores,

  /// The provisioning state of this resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The agent's local time zone represented in Windows format.
  final String? timeZone,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The WAN-link upload limit schedule that applies to any Job Run the agent executes. Data plane operations (migrating files) are affected. Control plane operations ensure seamless migration functionality and are not limited by this schedule. The schedule is interpreted with the agent's local time.
  final UploadLimitScheduleResponse? uploadLimitSchedule,

  /// Uptime of the Agent in seconds.
  final double? uptimeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentStatus': ?agentStatus,
      'agentVersion': ?agentVersion,
      'arcResourceId': ?arcResourceId,
      'arcVmUuid': ?arcVmUuid,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'errorDetails': ?errorDetails?.toMap(),
      'id': ?id,
      'lastStatusUpdate': ?lastStatusUpdate,
      'localIPAddress': ?localIPAddress,
      'memoryInMB': ?memoryInMB,
      'name': ?name,
      'numberOfCores': ?numberOfCores,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'timeZone': ?timeZone,
      'type': ?type,
      'uploadLimitSchedule': ?uploadLimitSchedule?.toMap(),
      'uptimeInSeconds': ?uptimeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentStatus: pulumi.decodeOptional(
        map['agentStatus'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      arcResourceId: pulumi.decodeOptional(
        map['arcResourceId'],
        pulumi.decodeString,
      ),
      arcVmUuid: pulumi.decodeOptional(map['arcVmUuid'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeNullableObject(
        map['errorDetails'],
        AgentPropertiesErrorDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastStatusUpdate: pulumi.decodeOptional(
        map['lastStatusUpdate'],
        pulumi.decodeString,
      ),
      localIPAddress: pulumi.decodeOptional(
        map['localIPAddress'],
        pulumi.decodeString,
      ),
      memoryInMB: pulumi.decodeOptional(map['memoryInMB'], pulumi.decodeNumber),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfCores: pulumi.decodeOptional(
        map['numberOfCores'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uploadLimitSchedule: pulumi.decodeNullableObject(
        map['uploadLimitSchedule'],
        UploadLimitScheduleResponse.fromMap,
      ),
      uptimeInSeconds: pulumi.decodeOptional(
        map['uptimeInSeconds'],
        pulumi.decodeNumber,
      ),
    );
  }
}
