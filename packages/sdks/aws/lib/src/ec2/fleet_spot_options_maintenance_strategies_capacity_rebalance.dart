// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetSpotOptionsMaintenanceStrategiesCapacityRebalance({
  /// The replacement strategy to use. Only available for fleets of `type` set to `maintain`. Valid values: `launch`.
  final pulumi.Input<String?>? replacementStrategy,
  final pulumi.Input<int?>? terminationDelay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replacementStrategy': ?replacementStrategy,
      'terminationDelay': ?terminationDelay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replacementStrategy: pulumi.decodeOptionalInput(
        map['replacementStrategy'],
        pulumi.decodeString,
      ),
      terminationDelay: pulumi.decodeOptionalInput(
        map['terminationDelay'],
        pulumi.decodeInt,
      ),
    );
  }
}
