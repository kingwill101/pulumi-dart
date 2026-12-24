// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HoursOfOperationConfigStartTime({
  /// Specifies the hour of opening.
  required final pulumi.Input<int> hours,

  /// Specifies the minute of opening.
  required final pulumi.Input<int> minutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hours': hours, 'minutes': minutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeInput(map['minutes'], pulumi.decodeInt),
    );
  }
}
