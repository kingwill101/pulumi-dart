// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties that define a Log Analytics Workspace.
class const LogAnalyticsWorkspacePropertiesResponse({
  /// The list of connected agents.
  required final pulumi.Input<List<String>> connectedAgents,

  /// The Workspace Key.
  required final pulumi.Input<String> key,

  /// The Workspace ID.
  required final pulumi.Input<String> workspaceID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedAgents': connectedAgents,
      'key': key,
      'workspaceID': workspaceID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedAgents: pulumi.decodeInput(
        map['connectedAgents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      workspaceID: pulumi.decodeInput(map['workspaceID'], pulumi.decodeString),
    );
  }
}
