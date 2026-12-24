// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime({
  /// Starting hour of the 10-hour window for updates.
  final pulumi.Input<int?>? hours,

  /// Starting minute of the 10-hour window for updates.
  final pulumi.Input<int?>? minutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hours': ?hours, 'minutes': ?minutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeOptionalInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeOptionalInput(map['minutes'], pulumi.decodeInt),
    );
  }
}
