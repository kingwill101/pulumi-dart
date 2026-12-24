// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotFleetRequestSpotMaintenanceStrategiesCapacityRebalance({
  /// The replacement strategy to use. Only available for spot fleets with `fleetType` set to `maintain`. Valid values: `launch`.
  final pulumi.Input<String?>? replacementStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replacementStrategy': ?replacementStrategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replacementStrategy: pulumi.decodeOptionalInput(
        map['replacementStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
