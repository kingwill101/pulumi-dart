// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCapacityBlockReservationInterruptibleCapacityAllocation({
  /// Number of instances allocated as interruptible capacity within the Capacity Block reservation.
  required final pulumi.Input<int> instanceCount,

  /// ID of the interruptible Capacity Reservation associated with this allocation.
  required final pulumi.Input<String> interruptibleCapacityReservationId,

  /// Type of interruption that occurred. Either `spot-interruption` or `capacity-block-interruption`.
  required final pulumi.Input<String> interruptionType,

  /// Status of the interruptible capacity allocation. One of `pending`, `confirmed`, or `cancelled`.
  required final pulumi.Input<String> status,

  /// Target number of interruptible instances for the allocation.
  required final pulumi.Input<int> targetInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'interruptibleCapacityReservationId': interruptibleCapacityReservationId,
      'interruptionType': interruptionType,
      'status': status,
      'targetInstanceCount': targetInstanceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      interruptibleCapacityReservationId: pulumi.decodeInput(
        map['interruptibleCapacityReservationId'],
        pulumi.decodeString,
      ),
      interruptionType: pulumi.decodeInput(
        map['interruptionType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      targetInstanceCount: pulumi.decodeInput(
        map['targetInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
