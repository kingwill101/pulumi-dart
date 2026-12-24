// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkspacePrivateEndpointConnectionConnection({
  /// Actions required for a private endpoint connection.
  required final pulumi.Input<String> actionRequired,

  /// The description for the current state of a private endpoint connection.
  required final pulumi.Input<String> description,

  /// The name of the Databricks Workspace.
  required final pulumi.Input<String> name,

  /// The status of a private endpoint connection. Possible values are `Pending`, `Approved`, `Rejected` or `Disconnected`.
  required final pulumi.Input<String> status,

  /// The Databricks Workspace resource ID for the private link endpoint.
  required final pulumi.Input<String> workspacePrivateEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRequired': actionRequired,
      'description': description,
      'name': name,
      'status': status,
      'workspacePrivateEndpointId': workspacePrivateEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRequired: pulumi.decodeInput(
        map['actionRequired'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      workspacePrivateEndpointId: pulumi.decodeInput(
        map['workspacePrivateEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
