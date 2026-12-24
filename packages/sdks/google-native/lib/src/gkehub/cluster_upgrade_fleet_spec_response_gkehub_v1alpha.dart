// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_override_response_gkehub_v1alpha.dart';
import 'cluster_upgrade_post_conditions_response_gkehub_v1alpha.dart';

/// **ClusterUpgrade**: The configuration for the fleet-level ClusterUpgrade feature.
class const ClusterUpgradeFleetSpecResponseGkehubV1alpha({
  /// Allow users to override some properties of each GKE upgrade.
  required final pulumi.Input<
    List<ClusterUpgradeGKEUpgradeOverrideResponseGkehubV1alpha>
  >
  gkeUpgradeOverrides,

  /// Post conditions to evaluate to mark an upgrade COMPLETE. Required.
  required final pulumi.Input<ClusterUpgradePostConditionsResponseGkehubV1alpha>
  postConditions,

  /// This fleet consumes upgrades that have COMPLETE status code in the upstream fleets. See UpgradeStatus.Code for code definitions. The fleet name should be either fleet project number or id. This is defined as repeated for future proof reasons. Initial implementation will enforce at most one upstream fleet.
  required final pulumi.Input<List<String>> upstreamFleets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeUpgradeOverrides':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeOverrideResponseGkehubV1alpha>,
            List<Map<String, dynamic>>
          >(
            gkeUpgradeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeOverrideResponseGkehubV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postConditions':
          pulumi.Input.mapInputValue<
            ClusterUpgradePostConditionsResponseGkehubV1alpha,
            Map<String, dynamic>
          >(postConditions, (value) => value.toMap()),
      'upstreamFleets': upstreamFleets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeUpgradeOverrides: pulumi.decodeInput(
        map['gkeUpgradeOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUpgradeGKEUpgradeOverrideResponseGkehubV1alpha.fromMap,
        ),
      ),
      postConditions: pulumi.decodeObjectInput(
        map['postConditions'],
        ClusterUpgradePostConditionsResponseGkehubV1alpha.fromMap,
      ),
      upstreamFleets: pulumi.decodeInput(
        map['upstreamFleets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
