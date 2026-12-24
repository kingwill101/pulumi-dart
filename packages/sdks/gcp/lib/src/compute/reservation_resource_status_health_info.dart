// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationResourceStatusHealthInfo({
  /// (Output)
  /// The number of reservation blocks that are degraded.
  final pulumi.Input<int?>? degradedBlockCount,

  /// (Output)
  /// The health status of the reservation.
  final pulumi.Input<String?>? healthStatus,

  /// (Output)
  /// The number of reservation blocks that are healthy.
  final pulumi.Input<int?>? healthyBlockCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degradedBlockCount': ?degradedBlockCount,
      'healthStatus': ?healthStatus,
      'healthyBlockCount': ?healthyBlockCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degradedBlockCount: pulumi.decodeOptionalInput(
        map['degradedBlockCount'],
        pulumi.decodeInt,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      healthyBlockCount: pulumi.decodeOptionalInput(
        map['healthyBlockCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
