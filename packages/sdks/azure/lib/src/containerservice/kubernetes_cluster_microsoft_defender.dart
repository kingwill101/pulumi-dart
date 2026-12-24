// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterMicrosoftDefender({
  /// Specifies the ID of the Log Analytics Workspace where the audit logs collected by Microsoft Defender should be sent to.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
