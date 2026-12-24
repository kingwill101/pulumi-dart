// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the settings for producing output into a log analytics workspace.
class const ConnectionMonitorWorkspaceSettingsResponse({
  /// Log analytics workspace resource ID.
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workspaceResourceId': ?workspaceResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
