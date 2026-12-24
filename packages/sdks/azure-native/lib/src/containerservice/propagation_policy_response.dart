// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_profile_response.dart';

/// The propagation to be used for provisioning the namespace among the fleet.
class const PropagationPolicyResponse({
  /// The profile to be used for propagation via placement.
  final pulumi.Input<PlacementProfileResponse?>? placementProfile,

  /// The type of the policy to be used. Default is Placement.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'placementProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementProfileResponse,
            Map<String, dynamic>
          >(placementProfile, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      placementProfile: pulumi.decodeOptionalObjectInput(
        map['placementProfile'],
        PlacementProfileResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
