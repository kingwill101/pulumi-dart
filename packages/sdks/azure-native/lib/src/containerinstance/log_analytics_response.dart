// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container group log analytics information.
class const LogAnalyticsResponse({
  /// The log type to be used.
  final pulumi.Input<String?>? logType,

  /// Metadata for log analytics.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The workspace id for log analytics
  required final pulumi.Input<String> workspaceId,

  /// The workspace key for log analytics
  required final pulumi.Input<String> workspaceKey,

  /// The workspace resource id for log analytics
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logType': ?logType,
      'metadata': ?metadata,
      'workspaceId': workspaceId,
      'workspaceKey': workspaceKey,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logType: pulumi.decodeOptionalInput(map['logType'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      workspaceKey: pulumi.decodeInput(
        map['workspaceKey'],
        pulumi.decodeString,
      ),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
