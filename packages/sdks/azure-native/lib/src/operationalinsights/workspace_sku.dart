// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU (tier) of a workspace.
class const WorkspaceSku({
  /// The capacity reservation level in GB for this workspace, when CapacityReservation sku is selected.
  final pulumi.Input<int?>? capacityReservationLevel,

  /// The name of the SKU.
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationLevel': ?capacityReservationLevel,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationLevel: pulumi.decodeOptionalInput(
        map['capacityReservationLevel'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], (value) => value),
    );
  }
}
