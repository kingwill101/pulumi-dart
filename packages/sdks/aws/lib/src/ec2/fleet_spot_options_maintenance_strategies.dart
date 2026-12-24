// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_spot_options_maintenance_strategies_capacity_rebalance.dart';

class const FleetSpotOptionsMaintenanceStrategies({
  /// Nested argument containing the capacity rebalance for your fleet request. Defined below.
  final pulumi.Input<FleetSpotOptionsMaintenanceStrategiesCapacityRebalance?>?
  capacityRebalance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityRebalance':
          ?pulumi.Input.mapOptionalInputValue<
            FleetSpotOptionsMaintenanceStrategiesCapacityRebalance,
            Map<String, dynamic>
          >(capacityRebalance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityRebalance: pulumi.decodeOptionalObjectInput(
        map['capacityRebalance'],
        FleetSpotOptionsMaintenanceStrategiesCapacityRebalance.fromMap,
      ),
    );
  }
}
