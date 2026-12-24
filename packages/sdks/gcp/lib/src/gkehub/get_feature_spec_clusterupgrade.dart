// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_spec_clusterupgrade_gke_upgrade_override.dart';
import 'get_feature_spec_clusterupgrade_post_condition.dart';

class const GetFeatureSpecClusterupgrade({
  /// Configuration overrides for individual upgrades.
  required final pulumi.Input<
    List<GetFeatureSpecClusterupgradeGkeUpgradeOverride>
  >
  gkeUpgradeOverrides,

  /// Post conditions to override for the specified upgrade.
  required final pulumi.Input<List<GetFeatureSpecClusterupgradePostCondition>>
  postConditions,

  /// Specified if other fleet should be considered as a source of upgrades. Currently, at most one upstream fleet is allowed. The fleet name should be either fleet project number or id.
  required final pulumi.Input<List<String>> upstreamFleets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeUpgradeOverrides':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecClusterupgradeGkeUpgradeOverride>,
            List<Map<String, dynamic>>
          >(
            gkeUpgradeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecClusterupgradeGkeUpgradeOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postConditions':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecClusterupgradePostCondition>,
            List<Map<String, dynamic>>
          >(
            postConditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecClusterupgradePostCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upstreamFleets': upstreamFleets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeUpgradeOverrides: pulumi.decodeInput(
        map['gkeUpgradeOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecClusterupgradeGkeUpgradeOverride.fromMap,
        ),
      ),
      postConditions: pulumi.decodeInput(
        map['postConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecClusterupgradePostCondition.fromMap,
        ),
      ),
      upstreamFleets: pulumi.decodeInput(
        map['upstreamFleets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
