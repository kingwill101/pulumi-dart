// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseClusterMaintenanceWindow({
  /// The day of the week on which to apply maintenance updates. May be one of `monday` through `sunday`.
  required final pulumi.Input<String> day,

  /// The hour in UTC at which maintenance updates will be applied as a string in 24 hour format, e.g. `13:00`.
  required final pulumi.Input<String> hour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'hour': hour};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeString),
    );
  }
}
