// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_feature_condition_response_gkehub_v1beta.dart';
import 'cluster_upgrade_gkeupgrade_state_response_gkehub_v1beta.dart';

/// GKEUpgradeFeatureState contains feature states for GKE clusters in the scope.
class const ClusterUpgradeGKEUpgradeFeatureStateResponseGkehubV1beta({
  /// Current conditions of the feature.
  required final pulumi.Input<
    List<ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1beta>
  >
  conditions,

  /// Upgrade state. It will eventually replace `state`.
  required final pulumi.Input<
    List<ClusterUpgradeGKEUpgradeStateResponseGkehubV1beta>
  >
  upgradeState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1beta>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upgradeState':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeStateResponseGkehubV1beta>,
            List<Map<String, dynamic>>
          >(
            upgradeState,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeStateResponseGkehubV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1beta.fromMap,
        ),
      ),
      upgradeState: pulumi.decodeInput(
        map['upgradeState'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUpgradeGKEUpgradeStateResponseGkehubV1beta.fromMap,
        ),
      ),
    );
  }
}
