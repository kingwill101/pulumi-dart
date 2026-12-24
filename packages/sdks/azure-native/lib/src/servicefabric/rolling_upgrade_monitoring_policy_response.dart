// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy used for monitoring the application upgrade
class const RollingUpgradeMonitoringPolicyResponse({
  /// The compensating action to perform when a Monitored upgrade encounters monitoring policy or health policy violations. Invalid indicates the failure action is invalid. Rollback specifies that the upgrade will start rolling back automatically. Manual indicates that the upgrade will switch to UnmonitoredManual upgrade mode.
  required final pulumi.Input<String> failureAction,

  /// The amount of time to retry health evaluation when the application or cluster is unhealthy before FailureAction is executed. It is interpreted as a string representing an ISO 8601 duration with following format "hh:mm:ss.fff".
  required final pulumi.Input<String> healthCheckRetryTimeout,

  /// The amount of time that the application or cluster must remain healthy before the upgrade proceeds to the next upgrade domain. It is interpreted as a string representing an ISO 8601 duration with following format "hh:mm:ss.fff".
  required final pulumi.Input<String> healthCheckStableDuration,

  /// The amount of time to wait after completing an upgrade domain before applying health policies. It is interpreted as a string representing an ISO 8601 duration with following format "hh:mm:ss.fff".
  required final pulumi.Input<String> healthCheckWaitDuration,

  /// The amount of time each upgrade domain has to complete before FailureAction is executed. Cannot be larger than 12 hours. It is interpreted as a string representing an ISO 8601 duration with following format "hh:mm:ss.fff".
  required final pulumi.Input<String> upgradeDomainTimeout,

  /// The amount of time the overall upgrade has to complete before FailureAction is executed. Cannot be larger than 12 hours. It is interpreted as a string representing an ISO 8601 duration with following format "hh:mm:ss.fff".
  required final pulumi.Input<String> upgradeTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureAction': failureAction,
      'healthCheckRetryTimeout': healthCheckRetryTimeout,
      'healthCheckStableDuration': healthCheckStableDuration,
      'healthCheckWaitDuration': healthCheckWaitDuration,
      'upgradeDomainTimeout': upgradeDomainTimeout,
      'upgradeTimeout': upgradeTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureAction: pulumi.decodeInput(
        map['failureAction'],
        pulumi.decodeString,
      ),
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
