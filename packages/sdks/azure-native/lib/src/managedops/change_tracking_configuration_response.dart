// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the Change Tracking and Inventory service.
class const ChangeTrackingConfigurationResponse({
  /// Log analytics workspace resource ID used by the service.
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
