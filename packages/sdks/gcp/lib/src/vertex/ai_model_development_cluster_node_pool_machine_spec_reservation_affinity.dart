// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterNodePoolMachineSpecReservationAffinity({
  /// Specifies the reservation affinity type.
  /// Possible values:
  /// NO_RESERVATION
  /// ANY_RESERVATION
  /// SPECIFIC_RESERVATION
  required final pulumi.Input<String> reservationAffinityType,

  /// Corresponds to the label values of a reservation resource. This must be the
  /// resource name of the reservation, reservation block, or reservation sub-
  /// block.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reservationAffinityType': reservationAffinityType,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reservationAffinityType: pulumi.decodeInput(
        map['reservationAffinityType'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
