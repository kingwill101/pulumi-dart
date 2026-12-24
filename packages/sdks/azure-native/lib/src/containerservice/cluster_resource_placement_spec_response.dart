// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_policy_response.dart';

/// ClusterResourcePlacementSpec defines the desired state of ClusterResourcePlacement.
class const ClusterResourcePlacementSpecResponse({
  /// Policy defines how to select member clusters to place the selected resources. If unspecified, all the joined member clusters are selected.
  final pulumi.Input<PlacementPolicyResponse?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        PlacementPolicyResponse.fromMap,
      ),
    );
  }
}
