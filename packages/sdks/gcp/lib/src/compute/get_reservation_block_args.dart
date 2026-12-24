// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_reservation_block_get_reservation_block_args_doc}
/// Arguments for getReservationBlock.
/// {@endtemplate}
/// {@macro pulumi_compute_get_reservation_block_get_reservation_block_args_doc}
class const GetReservationBlockArgs({
  /// The name of the reservation block.
  required final pulumi.Input<String> name,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the parent reservation.
  ///
  /// - - -
  required final pulumi.Input<String> reservation,

  /// The zone where the reservation block resides.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': ?project,
      'reservation': reservation,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservation: pulumi.decodeInput(map['reservation'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
