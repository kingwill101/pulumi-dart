// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Capacity Reservation properties.
class const CapacityReservationPropertiesResponse({
  /// The last time Sku was updated.
  required final pulumi.Input<String> lastSkuUpdate,

  /// Minimum CapacityReservation value in Gigabytes.
  required final pulumi.Input<double> minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastSkuUpdate': lastSkuUpdate,
      'minCapacity': minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSkuUpdate: pulumi.decodeInput(
        map['lastSkuUpdate'],
        pulumi.decodeString,
      ),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeNumber),
    );
  }
}
