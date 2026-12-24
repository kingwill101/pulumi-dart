// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Log analytics workspace id and primary key
class const LogAnalyticsWorkspaceConfigResponse({
  /// Azure Log Analytics workspace ID
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workspaceId': ?workspaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
