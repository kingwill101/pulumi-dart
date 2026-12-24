// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGroupItsmReceiver({
  /// The unique connection identifier of the ITSM connection.
  required final pulumi.Input<String> connectionId,

  /// Specifies the name of the Action Group.
  required final pulumi.Input<String> name,

  /// The region of the workspace.
  required final pulumi.Input<String> region,

  /// A JSON blob for the configurations of the ITSM action. CreateMultipleWorkItems option will be part of this blob as well.
  required final pulumi.Input<String> ticketConfiguration,

  /// The Azure Log Analytics workspace ID where this connection is defined.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': connectionId,
      'name': name,
      'region': region,
      'ticketConfiguration': ticketConfiguration,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      ticketConfiguration: pulumi.decodeInput(
        map['ticketConfiguration'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
