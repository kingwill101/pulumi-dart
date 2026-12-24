// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupCapacityReservationSpecificationCapacityReservationTarget({
  /// List of On-Demand Capacity Reservation IDs. Conflicts with `capacityReservationResourceGroupArns`.
  final pulumi.Input<List<String>?>? capacityReservationIds,

  /// List of On-Demand Capacity Reservation Resource Group Arns. Conflicts with `capacityReservationIds`.
  final pulumi.Input<List<String>?>? capacityReservationResourceGroupArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationIds': ?capacityReservationIds,
      'capacityReservationResourceGroupArns':
          ?capacityReservationResourceGroupArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationIds: pulumi.decodeOptionalInput(
        map['capacityReservationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capacityReservationResourceGroupArns: pulumi.decodeOptionalInput(
        map['capacityReservationResourceGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
