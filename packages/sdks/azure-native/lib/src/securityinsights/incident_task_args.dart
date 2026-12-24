// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_info.dart';

/// {@template pulumi_securityinsights_incident_task_args_doc}
/// The set of arguments for IncidentTask.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_incident_task_args_doc}
class const IncidentTaskArgs({
  /// Information on the client (user or application) that made some action
  final pulumi.Input<ClientInfo?>? createdBy,

  /// The description of the task
  final pulumi.Input<String?>? description,

  /// Incident ID
  required final pulumi.Input<String> incidentId,

  /// Incident task ID
  final pulumi.Input<String?>? incidentTaskId,

  /// Information on the client (user or application) that made some action
  final pulumi.Input<ClientInfo?>? lastModifiedBy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The status of the task
  required final pulumi.Input<dynamic> status,

  /// The title of the task
  required final pulumi.Input<String> title,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy':
          ?pulumi.Input.mapOptionalInputValue<ClientInfo, Map<String, dynamic>>(
            createdBy,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'incidentId': incidentId,
      'incidentTaskId': ?incidentTaskId,
      'lastModifiedBy':
          ?pulumi.Input.mapOptionalInputValue<ClientInfo, Map<String, dynamic>>(
            lastModifiedBy,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'status': status,
      'title': title,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeOptionalObjectInput(
        map['createdBy'],
        ClientInfo.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      incidentId: pulumi.decodeInput(map['incidentId'], pulumi.decodeString),
      incidentTaskId: pulumi.decodeOptionalInput(
        map['incidentTaskId'],
        pulumi.decodeString,
      ),
      lastModifiedBy: pulumi.decodeOptionalObjectInput(
        map['lastModifiedBy'],
        ClientInfo.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], (value) => value),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
