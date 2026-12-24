// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_v1_affinity.dart';
import 'placement_v1_toleration.dart';

/// PlacementPolicy contains the rules to select target member clusters to place the selected resources. Note that only clusters that are both joined and satisfying the rules will be selected. You can only specify at most one of the two fields: ClusterNames and Affinity. If none is specified, all the joined clusters are selected.
class const PlacementV1PlacementPolicy({
  /// Affinity contains cluster affinity scheduling rules. Defines which member clusters to place the selected resources. Only valid if the placement type is "PickAll" or "PickN".
  final pulumi.Input<PlacementV1Affinity?>? affinity,

  /// ClusterNames contains a list of names of MemberCluster to place the selected resources. Only valid if the placement type is "PickFixed"
  final pulumi.Input<List<String>?>? clusterNames,

  /// Type of placement. Can be "PickAll", "PickN" or "PickFixed". Default is PickAll.
  final pulumi.Input<dynamic>? placementType,

  /// If specified, the ClusterResourcePlacement's Tolerations. Tolerations cannot be updated or deleted. This field is beta-level and is for the taints and tolerations feature.
  final pulumi.Input<List<PlacementV1Toleration>?>? tolerations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinity':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementV1Affinity,
            Map<String, dynamic>
          >(affinity, (value) => value.toMap()),
      'clusterNames': ?clusterNames,
      'placementType': ?placementType,
      'tolerations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlacementV1Toleration>,
            List<Map<String, dynamic>>
          >(
            tolerations,
            (value) =>
                pulumi.Input.encodeList<
                  PlacementV1Toleration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinity: pulumi.decodeOptionalObjectInput(
        map['affinity'],
        PlacementV1Affinity.fromMap,
      ),
      clusterNames: pulumi.decodeOptionalInput(
        map['clusterNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      placementType: pulumi.decodeOptionalInput(
        map['placementType'],
        (value) => value,
      ),
      tolerations: pulumi.decodeOptionalInput(
        map['tolerations'],
        (value) =>
            pulumi.decodeObjectList(value, PlacementV1Toleration.fromMap),
      ),
    );
  }
}
