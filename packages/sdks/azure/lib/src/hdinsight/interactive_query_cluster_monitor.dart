// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterMonitor({
  /// The Operations Management Suite (OMS) workspace ID.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The Operations Management Suite (OMS) workspace key.
  required final pulumi.Input<String> primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'primaryKey': primaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeInput(map['primaryKey'], pulumi.decodeString),
    );
  }
}
