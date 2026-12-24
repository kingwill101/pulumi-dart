// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_spec_clusterupgrade_gke_upgrade_override_post_conditions.dart';
import 'feature_spec_clusterupgrade_gke_upgrade_override_upgrade.dart';

class const FeatureSpecClusterupgradeGkeUpgradeOverride({
  /// Post conditions to override for the specified upgrade.
  /// Structure is documented below.
  required final pulumi.Input<
    FeatureSpecClusterupgradeGkeUpgradeOverridePostConditions
  >
  postConditions,

  /// Which upgrade to override.
  /// Structure is documented below.
  required final pulumi.Input<
    FeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade
  >
  upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postConditions':
          pulumi.Input.mapInputValue<
            FeatureSpecClusterupgradeGkeUpgradeOverridePostConditions,
            Map<String, dynamic>
          >(postConditions, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            FeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postConditions: pulumi.decodeObjectInput(
        map['postConditions'],
        FeatureSpecClusterupgradeGkeUpgradeOverridePostConditions.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        FeatureSpecClusterupgradeGkeUpgradeOverrideUpgrade.fromMap,
      ),
    );
  }
}
