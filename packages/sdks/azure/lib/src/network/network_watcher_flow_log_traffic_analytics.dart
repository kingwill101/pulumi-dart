// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkWatcherFlowLogTrafficAnalytics({
  /// Boolean flag to enable/disable traffic analytics.
  required final pulumi.Input<bool> enabled,

  /// How frequently service should do flow analytics in minutes. Defaults to `60`.
  final pulumi.Input<int?>? intervalInMinutes,

  /// The resource GUID of the attached workspace.
  required final pulumi.Input<String> workspaceId,

  /// The location of the attached workspace.
  required final pulumi.Input<String> workspaceRegion,

  /// The resource ID of the attached workspace.
  required final pulumi.Input<String> workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'intervalInMinutes': ?intervalInMinutes,
      'workspaceId': workspaceId,
      'workspaceRegion': workspaceRegion,
      'workspaceResourceId': workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      intervalInMinutes: pulumi.decodeOptionalInput(
        map['intervalInMinutes'],
        pulumi.decodeInt,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      workspaceRegion: pulumi.decodeInput(
        map['workspaceRegion'],
        pulumi.decodeString,
      ),
      workspaceResourceId: pulumi.decodeInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
