// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationResourceStatusHealthInfo({
  /// The number of reservation blocks that are degraded.
  required final pulumi.Input<int> degradedBlockCount,

  /// The health status of the reservation.
  required final pulumi.Input<String> healthStatus,

  /// The number of reservation blocks that are healthy.
  required final pulumi.Input<int> healthyBlockCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degradedBlockCount': degradedBlockCount,
      'healthStatus': healthStatus,
      'healthyBlockCount': healthyBlockCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degradedBlockCount: pulumi.decodeInput(
        map['degradedBlockCount'],
        pulumi.decodeInt,
      ),
      healthStatus: pulumi.decodeInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      healthyBlockCount: pulumi.decodeInput(
        map['healthyBlockCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
