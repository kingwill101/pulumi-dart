// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationConfigHostGceInstanceBoostConfigReservationAffinity({
  /// Type of reservation consumption.
  /// Possible values are: `NO_RESERVATION`, `ANY_RESERVATION`, `SPECIFIC_RESERVATION`.
  final pulumi.Input<String?>? consumeReservationType,

  /// Label key of reservation resource.
  final pulumi.Input<String?>? key,

  /// Label values of reservation resources.
  /// Valid values are either the name of a reservation in the same project
  /// or "projects/{project}/reservations/{reservation}" to target a shared
  /// reservation in the same zone but in a different project.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumeReservationType': ?consumeReservationType,
      'key': ?key,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumeReservationType: pulumi.decodeOptionalInput(
        map['consumeReservationType'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
