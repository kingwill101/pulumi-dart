// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_policy_delta_health_policy.dart';
import 'cluster_upgrade_policy_health_policy.dart';

class const ClusterUpgradePolicy({
  /// A `deltaHealthPolicy` block as defined below
  final pulumi.Input<ClusterUpgradePolicyDeltaHealthPolicy?>? deltaHealthPolicy,

  /// Indicates whether to restart the Service Fabric node even if only dynamic configurations have changed.
  final pulumi.Input<bool?>? forceRestartEnabled,

  /// Specifies the duration, in "hh:mm:ss" string format, after which Service Fabric retries the health check if the previous health check fails. Defaults to `00:45:00`.
  final pulumi.Input<String?>? healthCheckRetryTimeout,

  /// Specifies the duration, in "hh:mm:ss" string format, that Service Fabric waits in order to verify that the cluster is stable before it continues to the next upgrade domain or completes the upgrade. This wait duration prevents undetected changes of health right after the health check is performed. Defaults to `00:01:00`.
  final pulumi.Input<String?>? healthCheckStableDuration,

  /// Specifies the duration, in "hh:mm:ss" string format, that Service Fabric waits before it performs the initial health check after it finishes the upgrade on the upgrade domain. Defaults to `00:00:30`.
  final pulumi.Input<String?>? healthCheckWaitDuration,

  /// A `healthPolicy` block as defined below
  final pulumi.Input<ClusterUpgradePolicyHealthPolicy?>? healthPolicy,

  /// Specifies the duration, in "hh:mm:ss" string format, that Service Fabric takes to upgrade a single upgrade domain. After this period, the upgrade fails. Defaults to `02:00:00`.
  final pulumi.Input<String?>? upgradeDomainTimeout,

  /// Specifies the duration, in "hh:mm:ss" string format, that Service Fabric waits for a replica set to reconfigure into a safe state, if it is not already in a safe state, before Service Fabric proceeds with the upgrade. Defaults to `10675199.02:48:05.4775807`.
  final pulumi.Input<String?>? upgradeReplicaSetCheckTimeout,

  /// Specifies the duration, in "hh:mm:ss" string format, that Service Fabric takes for the entire upgrade. After this period, the upgrade fails. Defaults to `12:00:00`.
  final pulumi.Input<String?>? upgradeTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deltaHealthPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradePolicyDeltaHealthPolicy,
            Map<String, dynamic>
          >(deltaHealthPolicy, (value) => value.toMap()),
      'forceRestartEnabled': ?forceRestartEnabled,
      'healthCheckRetryTimeout': ?healthCheckRetryTimeout,
      'healthCheckStableDuration': ?healthCheckStableDuration,
      'healthCheckWaitDuration': ?healthCheckWaitDuration,
      'healthPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradePolicyHealthPolicy,
            Map<String, dynamic>
          >(healthPolicy, (value) => value.toMap()),
      'upgradeDomainTimeout': ?upgradeDomainTimeout,
      'upgradeReplicaSetCheckTimeout': ?upgradeReplicaSetCheckTimeout,
      'upgradeTimeout': ?upgradeTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deltaHealthPolicy: pulumi.decodeOptionalObjectInput(
        map['deltaHealthPolicy'],
        ClusterUpgradePolicyDeltaHealthPolicy.fromMap,
      ),
      forceRestartEnabled: pulumi.decodeOptionalInput(
        map['forceRestartEnabled'],
        pulumi.decodeBool,
      ),
      healthCheckRetryTimeout: pulumi.decodeOptionalInput(
        map['healthCheckRetryTimeout'],
        pulumi.decodeString,
      ),
      healthCheckStableDuration: pulumi.decodeOptionalInput(
        map['healthCheckStableDuration'],
        pulumi.decodeString,
      ),
      healthCheckWaitDuration: pulumi.decodeOptionalInput(
        map['healthCheckWaitDuration'],
        pulumi.decodeString,
      ),
      healthPolicy: pulumi.decodeOptionalObjectInput(
        map['healthPolicy'],
        ClusterUpgradePolicyHealthPolicy.fromMap,
      ),
      upgradeDomainTimeout: pulumi.decodeOptionalInput(
        map['upgradeDomainTimeout'],
        pulumi.decodeString,
      ),
      upgradeReplicaSetCheckTimeout: pulumi.decodeOptionalInput(
        map['upgradeReplicaSetCheckTimeout'],
        pulumi.decodeString,
      ),
      upgradeTimeout: pulumi.decodeOptionalInput(
        map['upgradeTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
