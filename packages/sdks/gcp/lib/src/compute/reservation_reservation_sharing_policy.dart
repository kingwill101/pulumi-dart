// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationReservationSharingPolicy({
  /// Sharing config for all Google Cloud services.
  /// Possible values are: `ALLOW_ALL`, `DISALLOW_ALL`.
  final pulumi.Input<String?>? serviceShareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceShareType': ?serviceShareType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceShareType: pulumi.decodeOptionalInput(
        map['serviceShareType'],
        pulumi.decodeString,
      ),
    );
  }
}
