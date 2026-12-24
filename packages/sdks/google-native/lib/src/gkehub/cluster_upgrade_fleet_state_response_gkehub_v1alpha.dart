// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_feature_state_response_gkehub_v1alpha.dart';

/// **ClusterUpgrade**: The state for the fleet-level ClusterUpgrade feature.
class const ClusterUpgradeFleetStateResponseGkehubV1alpha({
  /// This fleets whose upstream_fleets contain the current fleet. The fleet name should be either fleet project number or id.
  required final pulumi.Input<List<String>> downstreamFleets,

  /// Feature state for GKE clusters.
  required final pulumi.Input<
    ClusterUpgradeGKEUpgradeFeatureStateResponseGkehubV1alpha
  >
  gkeState,

  /// A list of memberships ignored by the feature. For example, manually upgraded clusters can be ignored if they are newer than the default versions of its release channel. The membership resource is in the format: `projects/{p}/locations/{l}/membership/{m}`.
  required final pulumi.Input<Map<String, String>> ignored,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downstreamFleets': downstreamFleets,
      'gkeState':
          pulumi.Input.mapInputValue<
            ClusterUpgradeGKEUpgradeFeatureStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(gkeState, (value) => value.toMap()),
      'ignored': ignored,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downstreamFleets: pulumi.decodeInput(
        map['downstreamFleets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gkeState: pulumi.decodeObjectInput(
        map['gkeState'],
        ClusterUpgradeGKEUpgradeFeatureStateResponseGkehubV1alpha.fromMap,
      ),
      ignored: pulumi.decodeInput(
        map['ignored'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
