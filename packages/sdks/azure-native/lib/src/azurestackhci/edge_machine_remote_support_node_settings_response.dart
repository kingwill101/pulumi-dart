// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the settings of a remote support node.
class const EdgeMachineRemoteSupportNodeSettingsResponse({
  /// The error message, if any, from the last connection attempt.
  required final pulumi.Input<String> connectionErrorMessage,

  /// The current connection status of the remote support session.
  required final pulumi.Input<String> connectionStatus,

  /// The timestamp when the node settings were created, in UTC.
  required final pulumi.Input<String> createdAt,

  /// The state of the remote support node.
  required final pulumi.Input<String> state,

  /// The timestamp when the node settings were last updated, in UTC.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionErrorMessage': connectionErrorMessage,
      'connectionStatus': connectionStatus,
      'createdAt': createdAt,
      'state': state,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionErrorMessage: pulumi.decodeInput(
        map['connectionErrorMessage'],
        pulumi.decodeString,
      ),
      connectionStatus: pulumi.decodeInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
