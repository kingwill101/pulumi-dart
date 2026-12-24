// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spot_fleet_request_spot_maintenance_strategies_capacity_rebalance.dart';

class const SpotFleetRequestSpotMaintenanceStrategies({
  /// Nested argument containing the capacity rebalance for your fleet request. Defined below.
  final pulumi.Input<
    SpotFleetRequestSpotMaintenanceStrategiesCapacityRebalance?
  >?
  capacityRebalance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityRebalance':
          ?pulumi.Input.mapOptionalInputValue<
            SpotFleetRequestSpotMaintenanceStrategiesCapacityRebalance,
            Map<String, dynamic>
          >(capacityRebalance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityRebalance: pulumi.decodeOptionalObjectInput(
        map['capacityRebalance'],
        SpotFleetRequestSpotMaintenanceStrategiesCapacityRebalance.fromMap,
      ),
    );
  }
}
