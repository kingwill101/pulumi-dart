// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'affinity_response.dart';
import 'toleration_response.dart';

/// PlacementPolicy contains the rules to select target member clusters to place the selected resources. Note that only clusters that are both joined and satisfying the rules will be selected. You can only specify at most one of the two fields: ClusterNames and Affinity. If none is specified, all the joined clusters are selected.
class const PlacementPolicyResponse({
  /// Affinity contains cluster affinity scheduling rules. Defines which member clusters to place the selected resources. Only valid if the placement type is "PickAll" or "PickN".
  final pulumi.Input<AffinityResponse?>? affinity,

  /// ClusterNames contains a list of names of MemberCluster to place the selected resources. Only valid if the placement type is "PickFixed"
  final pulumi.Input<List<String>?>? clusterNames,

  /// Type of placement. Can be "PickAll", "PickN" or "PickFixed". Default is PickAll.
  final pulumi.Input<String?>? placementType,

  /// If specified, the ClusterResourcePlacement's Tolerations. Tolerations cannot be updated or deleted. This field is beta-level and is for the taints and tolerations feature.
  final pulumi.Input<List<TolerationResponse>?>? tolerations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinity':
          ?pulumi.Input.mapOptionalInputValue<
            AffinityResponse,
            Map<String, dynamic>
          >(affinity, (value) => value.toMap()),
      'clusterNames': ?clusterNames,
      'placementType': ?placementType,
      'tolerations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TolerationResponse>,
            List<Map<String, dynamic>>
          >(
            tolerations,
            (value) =>
                pulumi.Input.encodeList<
                  TolerationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinity: pulumi.decodeOptionalObjectInput(
        map['affinity'],
        AffinityResponse.fromMap,
      ),
      clusterNames: pulumi.decodeOptionalInput(
        map['clusterNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      placementType: pulumi.decodeOptionalInput(
        map['placementType'],
        pulumi.decodeString,
      ),
      tolerations: pulumi.decodeOptionalInput(
        map['tolerations'],
        (value) => pulumi.decodeObjectList(value, TolerationResponse.fromMap),
      ),
    );
  }
}
