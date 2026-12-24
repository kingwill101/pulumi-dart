// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade.dart';
import 'cluster_upgrade_post_conditions.dart';

/// Properties of a GKE upgrade that can be overridden by the user. For example, a user can skip soaking by overriding the soaking to 0.
class const ClusterUpgradeGKEUpgradeOverride({
  /// Post conditions to override for the specified upgrade (name + version). Required.
  required final pulumi.Input<ClusterUpgradePostConditions> postConditions,

  /// Which upgrade to override. Required.
  required final pulumi.Input<ClusterUpgradeGKEUpgrade> upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postConditions':
          pulumi.Input.mapInputValue<
            ClusterUpgradePostConditions,
            Map<String, dynamic>
          >(postConditions, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeGKEUpgrade,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postConditions: pulumi.decodeObjectInput(
        map['postConditions'],
        ClusterUpgradePostConditions.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ClusterUpgradeGKEUpgrade.fromMap,
      ),
    );
  }
}
