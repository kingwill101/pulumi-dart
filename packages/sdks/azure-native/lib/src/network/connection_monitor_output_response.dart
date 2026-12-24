// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_workspace_settings_response.dart';

/// Describes a connection monitor output destination.
class const ConnectionMonitorOutputResponse({
  /// Connection monitor output destination type. Currently, only "Workspace" is supported.
  final pulumi.Input<String?>? type,

  /// Describes the settings for producing output into a log analytics workspace.
  final pulumi.Input<ConnectionMonitorWorkspaceSettingsResponse?>?
  workspaceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'workspaceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorWorkspaceSettingsResponse,
            Map<String, dynamic>
          >(workspaceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      workspaceSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceSettings'],
        ConnectionMonitorWorkspaceSettingsResponse.fromMap,
      ),
    );
  }
}
