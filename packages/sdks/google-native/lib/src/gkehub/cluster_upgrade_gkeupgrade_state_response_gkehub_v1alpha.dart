// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_response_gkehub_v1alpha.dart';
import 'cluster_upgrade_upgrade_status_response_gkehub_v1alpha.dart';

/// GKEUpgradeState is a GKEUpgrade and its state at the scope and fleet level.
class const ClusterUpgradeGKEUpgradeStateResponseGkehubV1alpha({
  /// Number of GKE clusters in each status code.
  required final pulumi.Input<Map<String, String>> stats,

  /// Status of the upgrade.
  required final pulumi.Input<ClusterUpgradeUpgradeStatusResponseGkehubV1alpha>
  status,

  /// Which upgrade to track the state.
  required final pulumi.Input<ClusterUpgradeGKEUpgradeResponseGkehubV1alpha>
  upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stats': stats,
      'status':
          pulumi.Input.mapInputValue<
            ClusterUpgradeUpgradeStatusResponseGkehubV1alpha,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeGKEUpgradeResponseGkehubV1alpha,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stats: pulumi.decodeInput(
        map['stats'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        ClusterUpgradeUpgradeStatusResponseGkehubV1alpha.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ClusterUpgradeGKEUpgradeResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
