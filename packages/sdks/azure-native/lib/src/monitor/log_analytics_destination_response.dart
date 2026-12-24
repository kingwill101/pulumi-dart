// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Log Analytics destination.
class const LogAnalyticsDestinationResponse({
  /// A friendly name for the destination.
  /// This name should be unique across all destinations (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// The Customer ID of the Log Analytics workspace.
  required final pulumi.Input<String> workspaceId,

  /// The resource ID of the Log Analytics workspace.
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'workspaceId': workspaceId,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
