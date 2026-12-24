// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCapacityBlockReservationInterruptionInfo({
  /// Type of interruption that occurred. Either `spot-interruption` or `capacity-block-interruption`.
  required final pulumi.Input<String> interruptionType,

  /// ID of the source Capacity Reservation that originally held the capacity, if the reservation was created as a result of an interruption.
  required final pulumi.Input<String> sourceCapacityReservationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interruptionType': interruptionType,
      'sourceCapacityReservationId': sourceCapacityReservationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interruptionType: pulumi.decodeInput(
        map['interruptionType'],
        pulumi.decodeString,
      ),
      sourceCapacityReservationId: pulumi.decodeInput(
        map['sourceCapacityReservationId'],
        pulumi.decodeString,
      ),
    );
  }
}
