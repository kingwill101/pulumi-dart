// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_spec_clusterupgrade_gke_upgrade_override_post_condition.dart';
import 'get_feature_spec_clusterupgrade_gke_upgrade_override_upgrade.dart';

class const GetFeatureSpecClusterupgradeGkeUpgradeOverride({
  /// Post conditions to override for the specified upgrade.
  required final pulumi.Input<
    List<GetFeatureSpecClusterupgradeGkeUpgradeOverridePostCondition>
  >
  postConditions,

  /// Which upgrade to override.
  required final pulumi.Input<
    List<GetFeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade>
  >
  upgrades,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postConditions':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecClusterupgradeGkeUpgradeOverridePostCondition>,
            List<Map<String, dynamic>>
          >(
            postConditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecClusterupgradeGkeUpgradeOverridePostCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upgrades':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade>,
            List<Map<String, dynamic>>
          >(
            upgrades,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postConditions: pulumi.decodeInput(
        map['postConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecClusterupgradeGkeUpgradeOverridePostCondition.fromMap,
        ),
      ),
      upgrades: pulumi.decodeInput(
        map['upgrades'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade.fromMap,
        ),
      ),
    );
  }
}
