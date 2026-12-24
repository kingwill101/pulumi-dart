// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_incident_task_args_doc}
/// Arguments for getIncidentTask.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_incident_task_args_doc}
class const GetIncidentTaskArgs({
  /// Incident ID
  required final pulumi.Input<String> incidentId,

  /// Incident task ID
  required final pulumi.Input<String> incidentTaskId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incidentId': incidentId,
      'incidentTaskId': incidentTaskId,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incidentId: pulumi.decodeInput(map['incidentId'], pulumi.decodeString),
      incidentTaskId: pulumi.decodeInput(
        map['incidentTaskId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
