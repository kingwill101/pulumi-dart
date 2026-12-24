// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEndpointWithModelGardenDeploymentDeployConfigDedicatedResourcesMachineSpecReservationAffinity({
  /// Corresponds to the label key of a reservation resource. To target a
  /// SPECIFIC_RESERVATION by name, use `compute.googleapis.com/reservation-name`
  /// as the key and specify the name of your reservation as its value.
  final pulumi.Input<String?>? key,

  /// Specifies the reservation affinity type.
  /// Possible values:
  /// TYPE_UNSPECIFIED
  /// NO_RESERVATION
  /// ANY_RESERVATION
  /// SPECIFIC_RESERVATION
  required final pulumi.Input<String> reservationAffinityType,

  /// Corresponds to the label values of a reservation resource. This must be the
  /// full resource name of the reservation or reservation block.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'reservationAffinityType': reservationAffinityType,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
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
