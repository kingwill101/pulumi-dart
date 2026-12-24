// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_reservation_sub_block_get_reservation_sub_block_args_doc}
/// Arguments for getReservationSubBlock.
/// {@endtemplate}
/// {@macro pulumi_compute_get_reservation_sub_block_get_reservation_sub_block_args_doc}
class const GetReservationSubBlockArgs({
  /// The name of the reservation sub-block.
  required final pulumi.Input<String> name,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the parent reservation.
  ///
  /// - - -
  required final pulumi.Input<String> reservation,

  /// The name of the parent reservation block.
  required final pulumi.Input<String> reservationBlock,

  /// The zone where the reservation sub-block resides.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': ?project,
      'reservation': reservation,
      'reservationBlock': reservationBlock,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservation: pulumi.decodeInput(map['reservation'], pulumi.decodeString),
      reservationBlock: pulumi.decodeInput(
        map['reservationBlock'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
