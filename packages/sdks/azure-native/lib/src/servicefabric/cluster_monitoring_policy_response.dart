// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the monitoring policies for the cluster upgrade.
class const ClusterMonitoringPolicyResponse({
  /// The amount of time to retry health evaluation when the application or cluster is unhealthy before the upgrade rolls back. The timeout can be in either hh:mm:ss or in d.hh:mm:ss.ms format.
  required final pulumi.Input<String> healthCheckRetryTimeout,

  /// The amount of time that the application or cluster must remain healthy before the upgrade proceeds to the next upgrade domain. The duration can be in either hh:mm:ss or in d.hh:mm:ss.ms format.
  required final pulumi.Input<String> healthCheckStableDuration,

  /// The length of time to wait after completing an upgrade domain before performing health checks. The duration can be in either hh:mm:ss or in d.hh:mm:ss.ms format.
  required final pulumi.Input<String> healthCheckWaitDuration,

  /// The amount of time each upgrade domain has to complete before the upgrade rolls back. The timeout can be in either hh:mm:ss or in d.hh:mm:ss.ms format.
  required final pulumi.Input<String> upgradeDomainTimeout,

  /// The amount of time the overall upgrade has to complete before the upgrade rolls back. The timeout can be in either hh:mm:ss or in d.hh:mm:ss.ms format.
  required final pulumi.Input<String> upgradeTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckRetryTimeout': healthCheckRetryTimeout,
      'healthCheckStableDuration': healthCheckStableDuration,
      'healthCheckWaitDuration': healthCheckWaitDuration,
      'upgradeDomainTimeout': upgradeDomainTimeout,
      'upgradeTimeout': upgradeTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckRetryTimeout: pulumi.decodeInput(
        map['healthCheckRetryTimeout'],
        pulumi.decodeString,
      ),
      healthCheckStableDuration: pulumi.decodeInput(
        map['healthCheckStableDuration'],
        pulumi.decodeString,
      ),
      healthCheckWaitDuration: pulumi.decodeInput(
        map['healthCheckWaitDuration'],
        pulumi.decodeString,
      ),
      upgradeDomainTimeout: pulumi.decodeInput(
        map['upgradeDomainTimeout'],
        pulumi.decodeString,
      ),
      upgradeTimeout: pulumi.decodeInput(
        map['upgradeTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
