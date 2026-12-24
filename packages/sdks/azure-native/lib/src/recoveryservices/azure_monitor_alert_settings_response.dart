// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Azure Monitor based alerts
class const AzureMonitorAlertSettingsResponse({
  final pulumi.Input<String?>? alertsForAllFailoverIssues,
  final pulumi.Input<String?>? alertsForAllJobFailures,
  final pulumi.Input<String?>? alertsForAllReplicationIssues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertsForAllFailoverIssues': ?alertsForAllFailoverIssues,
      'alertsForAllJobFailures': ?alertsForAllJobFailures,
      'alertsForAllReplicationIssues': ?alertsForAllReplicationIssues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertsForAllFailoverIssues: pulumi.decodeOptionalInput(
        map['alertsForAllFailoverIssues'],
        pulumi.decodeString,
      ),
      alertsForAllJobFailures: pulumi.decodeOptionalInput(
        map['alertsForAllJobFailures'],
        pulumi.decodeString,
      ),
      alertsForAllReplicationIssues: pulumi.decodeOptionalInput(
        map['alertsForAllReplicationIssues'],
        pulumi.decodeString,
      ),
    );
  }
}
