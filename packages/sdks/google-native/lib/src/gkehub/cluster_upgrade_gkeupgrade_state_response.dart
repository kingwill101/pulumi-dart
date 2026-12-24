// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_response.dart';
import 'cluster_upgrade_upgrade_status_response.dart';

/// GKEUpgradeState is a GKEUpgrade and its state at the scope and fleet level.
class const ClusterUpgradeGKEUpgradeStateResponse({
  /// Number of GKE clusters in each status code.
  required final pulumi.Input<Map<String, String>> stats,

  /// Status of the upgrade.
  required final pulumi.Input<ClusterUpgradeUpgradeStatusResponse> status,

  /// Which upgrade to track the state.
  required final pulumi.Input<ClusterUpgradeGKEUpgradeResponse> upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stats': stats,
      'status':
          pulumi.Input.mapInputValue<
            ClusterUpgradeUpgradeStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeGKEUpgradeResponse,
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
        ClusterUpgradeUpgradeStatusResponse.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ClusterUpgradeGKEUpgradeResponse.fromMap,
      ),
    );
  }
}
