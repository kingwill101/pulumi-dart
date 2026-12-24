// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_gkeupgrade_feature_condition_response.dart';
import 'cluster_upgrade_gkeupgrade_state_response.dart';

/// GKEUpgradeFeatureState contains feature states for GKE clusters in the scope.
class const ClusterUpgradeGKEUpgradeFeatureStateResponse({
  /// Current conditions of the feature.
  required final pulumi.Input<
    List<ClusterUpgradeGKEUpgradeFeatureConditionResponse>
  >
  conditions,

  /// Upgrade state. It will eventually replace `state`.
  required final pulumi.Input<List<ClusterUpgradeGKEUpgradeStateResponse>>
  upgradeState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeFeatureConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeFeatureConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upgradeState':
          pulumi.Input.mapInputValue<
            List<ClusterUpgradeGKEUpgradeStateResponse>,
            List<Map<String, dynamic>>
          >(
            upgradeState,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUpgradeGKEUpgradeStateResponse,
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
          ClusterUpgradeGKEUpgradeFeatureConditionResponse.fromMap,
        ),
      ),
      upgradeState: pulumi.decodeInput(
        map['upgradeState'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUpgradeGKEUpgradeStateResponse.fromMap,
        ),
      ),
    );
  }
}
