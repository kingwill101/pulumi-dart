// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_feature_condition_response_gkehub_v1alpha.dart';
import 'cluster_upgrade_gkeupgrade_state_response_gkehub_v1alpha.dart';

/// GKEUpgradeFeatureState contains feature states for GKE clusters in the scope.
class const ClusterUpgradeGKEUpgradeFeatureStateResponseGkehubV1alpha({
  /// Current conditions of the feature.
  required final pulumi.Input<
    List<ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1alpha>
  >
  conditions,

  /// Upgrade state. It will eventually replace `state`.
  required final pulumi.Input<
    List<ClusterUpgradeGKEUpgradeStateResponseGkehubV1alpha>
  >
  upgradeState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1alpha>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upgradeState':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeStateResponseGkehubV1alpha>,
            List<Map<String, dynamic>>
          >(
            upgradeState,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeStateResponseGkehubV1alpha,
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
          ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1alpha.fromMap,
        ),
      ),
      upgradeState: pulumi.decodeInput(
        map['upgradeState'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUpgradeGKEUpgradeStateResponseGkehubV1alpha.fromMap,
        ),
      ),
    );
  }
}
