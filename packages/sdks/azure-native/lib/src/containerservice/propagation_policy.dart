// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_profile.dart';

/// The propagation to be used for provisioning the namespace among the fleet.
class const PropagationPolicy({
  /// The profile to be used for propagation via placement.
  final pulumi.Input<PlacementProfile?>? placementProfile,

  /// The type of the policy to be used. Default is Placement.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'placementProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementProfile,
            Map<String, dynamic>
          >(placementProfile, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      placementProfile: pulumi.decodeOptionalObjectInput(
        map['placementProfile'],
        PlacementProfile.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
