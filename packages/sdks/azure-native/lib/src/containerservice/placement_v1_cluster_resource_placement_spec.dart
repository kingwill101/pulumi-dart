// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_v1_placement_policy.dart';

/// ClusterResourcePlacementSpec defines the desired state of ClusterResourcePlacement.
class const PlacementV1ClusterResourcePlacementSpec({
  /// Policy defines how to select member clusters to place the selected resources. If unspecified, all the joined member clusters are selected.
  final pulumi.Input<PlacementV1PlacementPolicy?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementV1PlacementPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        PlacementV1PlacementPolicy.fromMap,
      ),
    );
  }
}
