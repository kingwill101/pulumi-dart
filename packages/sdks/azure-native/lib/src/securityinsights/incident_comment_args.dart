// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_incident_comment_args_doc}
/// The set of arguments for IncidentComment.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_incident_comment_args_doc}
class const IncidentCommentArgs({
  /// Incident comment ID
  final pulumi.Input<String?>? incidentCommentId,

  /// Incident ID
  required final pulumi.Input<String> incidentId,

  /// The comment message
  required final pulumi.Input<String> message,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incidentCommentId': ?incidentCommentId,
      'incidentId': incidentId,
      'message': message,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incidentCommentId: pulumi.decodeOptionalInput(
        map['incidentCommentId'],
        pulumi.decodeString,
      ),
      incidentId: pulumi.decodeInput(map['incidentId'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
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
