// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VaultMonitoring({
  /// Enabling/Disabling built-in Azure Monitor alerts for all failover issues. Defaults to `true`.
  final pulumi.Input<bool?>? alertsForAllFailoverIssuesEnabled,

  /// Enabling/Disabling built-in Azure Monitor alerts for security scenarios and job failure scenarios. Defaults to `true`.
  final pulumi.Input<bool?>? alertsForAllJobFailuresEnabled,

  /// Enabling/Disabling built-in Azure Monitor alerts for all replication issues. Defaults to `true`.
  final pulumi.Input<bool?>? alertsForAllReplicationIssuesEnabled,

  /// Enabling/Disabling alerts from the older (classic alerts) solution. Defaults to `true`. More details could be found [here](https://learn.microsoft.com/en-us/azure/backup/monitoring-and-alerts-overview).
  final pulumi.Input<bool?>? alertsForCriticalOperationFailuresEnabled,

  /// Enabling/Disabling email notifications for site recovery (classic alerts) solution. Defaults to `true`.
  final pulumi.Input<bool?>? emailNotificationsForSiteRecoveryEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertsForAllFailoverIssuesEnabled': ?alertsForAllFailoverIssuesEnabled,
      'alertsForAllJobFailuresEnabled': ?alertsForAllJobFailuresEnabled,
      'alertsForAllReplicationIssuesEnabled':
          ?alertsForAllReplicationIssuesEnabled,
      'alertsForCriticalOperationFailuresEnabled':
          ?alertsForCriticalOperationFailuresEnabled,
      'emailNotificationsForSiteRecoveryEnabled':
          ?emailNotificationsForSiteRecoveryEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertsForAllFailoverIssuesEnabled: pulumi.decodeOptionalInput(
        map['alertsForAllFailoverIssuesEnabled'],
        pulumi.decodeBool,
      ),
      alertsForAllJobFailuresEnabled: pulumi.decodeOptionalInput(
        map['alertsForAllJobFailuresEnabled'],
        pulumi.decodeBool,
      ),
      alertsForAllReplicationIssuesEnabled: pulumi.decodeOptionalInput(
        map['alertsForAllReplicationIssuesEnabled'],
        pulumi.decodeBool,
      ),
      alertsForCriticalOperationFailuresEnabled: pulumi.decodeOptionalInput(
        map['alertsForCriticalOperationFailuresEnabled'],
        pulumi.decodeBool,
      ),
      emailNotificationsForSiteRecoveryEnabled: pulumi.decodeOptionalInput(
        map['emailNotificationsForSiteRecoveryEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
