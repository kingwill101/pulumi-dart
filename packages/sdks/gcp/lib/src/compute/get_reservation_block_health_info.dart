// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationBlockHealthInfo({
  /// The number of sub-blocks that are degraded.
  required final pulumi.Input<int> degradedSubBlockCount,

  /// The health status of the reservation block.
  required final pulumi.Input<String> healthStatus,

  /// The number of sub-blocks that are healthy.
  required final pulumi.Input<int> healthySubBlockCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degradedSubBlockCount': degradedSubBlockCount,
      'healthStatus': healthStatus,
      'healthySubBlockCount': healthySubBlockCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degradedSubBlockCount: pulumi.decodeInput(
        map['degradedSubBlockCount'],
        pulumi.decodeInt,
      ),
      healthStatus: pulumi.decodeInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      healthySubBlockCount: pulumi.decodeInput(
        map['healthySubBlockCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
