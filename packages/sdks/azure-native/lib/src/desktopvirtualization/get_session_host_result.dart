// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_host_health_check_report_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSessionHost.
class const GetSessionHostResult({
  /// Number of active sessions on SessionHost.
  final int? activeSessions,

  /// Version of agent on SessionHost.
  final String? agentVersion,

  /// Allow a new session.
  final bool? allowNewSession,

  /// User assigned to SessionHost.
  final String? assignedUser,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Number of disconnected sessions on SessionHost.
  final int? disconnectedSessions,

  /// Friendly name of SessionHost
  final String? friendlyName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Last heart beat from SessionHost.
  final String? lastHeartBeat,

  /// The last time update was completed.
  final String? lastSessionHostUpdateTime,

  /// The timestamp of the last update.
  final String? lastUpdateTime,

  /// The name of the resource
  final String? name,

  /// ObjectId of SessionHost. (internal use)
  final String? objectId,

  /// The version of the OS on the session host.
  final String? osVersion,

  /// Number of pending sessions on SessionHost.
  final int? pendingSessions,

  /// Resource Id of SessionHost's underlying virtual machine.
  final String? resourceId,

  /// SessionHostConfiguration version reference at the time the update is initiated, in the format of date time. Example: 2024-04-26T04:56:45Z
  final String? sessionHostConfiguration,

  /// List of SessionHostHealthCheckReports
  final List<SessionHostHealthCheckReportResponse>?
  sessionHostHealthCheckResults,

  /// Number of sessions on SessionHost.
  final int? sessions,

  /// Status for a SessionHost.
  final String? status,

  /// The timestamp of the status.
  final String? statusTimestamp,

  /// The version of the side by side stack on the session host.
  final String? sxSStackVersion,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The error message.
  final String? updateErrorMessage,

  /// Update state of a SessionHost.
  final String? updateState,

  /// Virtual Machine Id of SessionHost's underlying virtual machine.
  final String? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeSessions': ?activeSessions,
      'agentVersion': ?agentVersion,
      'allowNewSession': ?allowNewSession,
      'assignedUser': ?assignedUser,
      'azureApiVersion': ?azureApiVersion,
      'disconnectedSessions': ?disconnectedSessions,
      'friendlyName': ?friendlyName,
      'id': ?id,
      'lastHeartBeat': ?lastHeartBeat,
      'lastSessionHostUpdateTime': ?lastSessionHostUpdateTime,
      'lastUpdateTime': ?lastUpdateTime,
      'name': ?name,
      'objectId': ?objectId,
      'osVersion': ?osVersion,
      'pendingSessions': ?pendingSessions,
      'resourceId': ?resourceId,
      'sessionHostConfiguration': ?sessionHostConfiguration,
      'sessionHostHealthCheckResults': ?switch (sessionHostHealthCheckResults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SessionHostHealthCheckReportResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sessions': ?sessions,
      'status': ?status,
      'statusTimestamp': ?statusTimestamp,
      'sxSStackVersion': ?sxSStackVersion,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updateErrorMessage': ?updateErrorMessage,
      'updateState': ?updateState,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeSessions: pulumi.decodeOptional(
        map['activeSessions'],
        pulumi.decodeInt,
      ),
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      allowNewSession: pulumi.decodeOptional(
        map['allowNewSession'],
        pulumi.decodeBool,
      ),
      assignedUser: pulumi.decodeOptional(
        map['assignedUser'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disconnectedSessions: pulumi.decodeOptional(
        map['disconnectedSessions'],
        pulumi.decodeInt,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastHeartBeat: pulumi.decodeOptional(
        map['lastHeartBeat'],
        pulumi.decodeString,
      ),
      lastSessionHostUpdateTime: pulumi.decodeOptional(
        map['lastSessionHostUpdateTime'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeOptional(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      osVersion: pulumi.decodeOptional(map['osVersion'], pulumi.decodeString),
      pendingSessions: pulumi.decodeOptional(
        map['pendingSessions'],
        pulumi.decodeInt,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      sessionHostConfiguration: pulumi.decodeOptional(
        map['sessionHostConfiguration'],
        pulumi.decodeString,
      ),
      sessionHostHealthCheckResults: pulumi.decodeOptional(
        map['sessionHostHealthCheckResults'],
        (value) => pulumi.decodeObjectList(
          value,
          SessionHostHealthCheckReportResponse.fromMap,
        ),
      ),
      sessions: pulumi.decodeOptional(map['sessions'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusTimestamp: pulumi.decodeOptional(
        map['statusTimestamp'],
        pulumi.decodeString,
      ),
      sxSStackVersion: pulumi.decodeOptional(
        map['sxSStackVersion'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateErrorMessage: pulumi.decodeOptional(
        map['updateErrorMessage'],
        pulumi.decodeString,
      ),
      updateState: pulumi.decodeOptional(
        map['updateState'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeOptional(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
