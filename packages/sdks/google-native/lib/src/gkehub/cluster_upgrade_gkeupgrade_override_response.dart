// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_response.dart';
import 'cluster_upgrade_post_conditions_response.dart';

/// Properties of a GKE upgrade that can be overridden by the user. For example, a user can skip soaking by overriding the soaking to 0.
class const ClusterUpgradeGKEUpgradeOverrideResponse({
  /// Post conditions to override for the specified upgrade (name + version). Required.
  required final pulumi.Input<ClusterUpgradePostConditionsResponse>
  postConditions,

  /// Which upgrade to override. Required.
  required final pulumi.Input<ClusterUpgradeGKEUpgradeResponse> upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postConditions':
          pulumi.Input.mapInputValue<
            ClusterUpgradePostConditionsResponse,
            Map<String, dynamic>
          >(postConditions, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeGKEUpgradeResponse,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postConditions: pulumi.decodeObjectInput(
        map['postConditions'],
        ClusterUpgradePostConditionsResponse.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ClusterUpgradeGKEUpgradeResponse.fromMap,
      ),
    );
  }
}
