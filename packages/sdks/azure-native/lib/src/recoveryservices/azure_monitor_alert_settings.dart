// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Azure Monitor based alerts
class const AzureMonitorAlertSettings({
  final pulumi.Input<dynamic>? alertsForAllFailoverIssues,
  final pulumi.Input<dynamic>? alertsForAllJobFailures,
  final pulumi.Input<dynamic>? alertsForAllReplicationIssues,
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
        (value) => value,
      ),
      alertsForAllJobFailures: pulumi.decodeOptionalInput(
        map['alertsForAllJobFailures'],
        (value) => value,
      ),
      alertsForAllReplicationIssues: pulumi.decodeOptionalInput(
        map['alertsForAllReplicationIssues'],
        (value) => value,
      ),
    );
  }
}
