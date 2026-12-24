// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_override_gkehub_v1beta.dart';
import 'cluster_upgrade_post_conditions_gkehub_v1beta.dart';

/// **ClusterUpgrade**: The configuration for the fleet-level ClusterUpgrade feature.
class const ClusterUpgradeFleetSpecGkehubV1beta({
  /// Allow users to override some properties of each GKE upgrade.
  final pulumi.Input<List<ClusterUpgradeGKEUpgradeOverrideGkehubV1beta>?>?
  gkeUpgradeOverrides,

  /// Post conditions to evaluate to mark an upgrade COMPLETE. Required.
  required final pulumi.Input<ClusterUpgradePostConditionsGkehubV1beta>
  postConditions,

  /// This fleet consumes upgrades that have COMPLETE status code in the upstream fleets. See UpgradeStatus.Code for code definitions. The fleet name should be either fleet project number or id. This is defined as repeated for future proof reasons. Initial implementation will enforce at most one upstream fleet.
  final pulumi.Input<List<String>?>? upstreamFleets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeUpgradeOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterUpgradeGKEUpgradeOverrideGkehubV1beta>,
            List<Map<String, dynamic>>
          >(
            gkeUpgradeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeOverrideGkehubV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postConditions':
          pulumi.Input.mapInputValue<
            ClusterUpgradePostConditionsGkehubV1beta,
            Map<String, dynamic>
          >(postConditions, (value) => value.toMap()),
      'upstreamFleets': ?upstreamFleets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeUpgradeOverrides: pulumi.decodeOptionalInput(
        map['gkeUpgradeOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUpgradeGKEUpgradeOverrideGkehubV1beta.fromMap,
        ),
      ),
      postConditions: pulumi.decodeObjectInput(
        map['postConditions'],
        ClusterUpgradePostConditionsGkehubV1beta.fromMap,
      ),
      upstreamFleets: pulumi.decodeOptionalInput(
        map['upstreamFleets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
