// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_response_gkehub_v1alpha.dart';
import 'cluster_upgrade_post_conditions_response_gkehub_v1alpha.dart';

/// Properties of a GKE upgrade that can be overridden by the user. For example, a user can skip soaking by overriding the soaking to 0.
class const ClusterUpgradeGKEUpgradeOverrideResponseGkehubV1alpha({
  /// Post conditions to override for the specified upgrade (name + version). Required.
  required final pulumi.Input<ClusterUpgradePostConditionsResponseGkehubV1alpha>
  postConditions,

  /// Which upgrade to override. Required.
  required final pulumi.Input<ClusterUpgradeGKEUpgradeResponseGkehubV1alpha>
  upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postConditions':
          pulumi.Input.mapInputValue<
            ClusterUpgradePostConditionsResponseGkehubV1alpha,
            Map<String, dynamic>
          >(postConditions, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeGKEUpgradeResponseGkehubV1alpha,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postConditions: pulumi.decodeObjectInput(
        map['postConditions'],
        ClusterUpgradePostConditionsResponseGkehubV1alpha.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ClusterUpgradeGKEUpgradeResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
