// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_workspace_settings.dart';

/// Describes a connection monitor output destination.
class const ConnectionMonitorOutput({
  /// Connection monitor output destination type. Currently, only "Workspace" is supported.
  final pulumi.Input<dynamic>? type,

  /// Describes the settings for producing output into a log analytics workspace.
  final pulumi.Input<ConnectionMonitorWorkspaceSettings?>? workspaceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'workspaceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorWorkspaceSettings,
            Map<String, dynamic>
          >(workspaceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      workspaceSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceSettings'],
        ConnectionMonitorWorkspaceSettings.fromMap,
      ),
    );
  }
}
