// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetOnDemandOptionsCapacityReservationOptions({
  /// Indicates whether to use unused Capacity Reservations for fulfilling On-Demand capacity. Valid values: `use-capacity-reservations-first`.
  final pulumi.Input<String?>? usageStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'usageStrategy': ?usageStrategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usageStrategy: pulumi.decodeOptionalInput(
        map['usageStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
