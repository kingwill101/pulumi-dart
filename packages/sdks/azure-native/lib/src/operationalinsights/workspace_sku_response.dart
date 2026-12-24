// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU (tier) of a workspace.
class const WorkspaceSkuResponse({
  /// The capacity reservation level in GB for this workspace, when CapacityReservation sku is selected.
  final pulumi.Input<int?>? capacityReservationLevel,

  /// The last time when the sku was updated.
  required final pulumi.Input<String> lastSkuUpdate,

  /// The name of the SKU.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationLevel': ?capacityReservationLevel,
      'lastSkuUpdate': lastSkuUpdate,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationLevel: pulumi.decodeOptionalInput(
        map['capacityReservationLevel'],
        pulumi.decodeInt,
      ),
      lastSkuUpdate: pulumi.decodeInput(
        map['lastSkuUpdate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
