// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupAvailabilityZoneDistribution({
  /// The strategy to use for distributing capacity across the Availability Zones. Valid values are `balanced-only`, `balanced-best-effort`, and `reservations-then-balanced`. Default is `balanced-best-effort`. When `reservations-then-balanced` is set, you must also specify Capacity Reservations to prioritize through `capacityReservationSpecification` (or via a launch template) using a Capacity Reservation ID or Capacity Reservation resource group ARN.
  final pulumi.Input<String?>? capacityDistributionStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityDistributionStrategy': ?capacityDistributionStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityDistributionStrategy: pulumi.decodeOptionalInput(
        map['capacityDistributionStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
