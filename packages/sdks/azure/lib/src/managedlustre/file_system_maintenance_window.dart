// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileSystemMaintenanceWindow({
  /// The day of the week on which the maintenance window will occur. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` and `Saturday`.
  required final pulumi.Input<String> dayOfWeek,

  /// The time of day (in UTC) to start the maintenance window.
  required final pulumi.Input<String> timeOfDayInUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'timeOfDayInUtc': timeOfDayInUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      timeOfDayInUtc: pulumi.decodeInput(
        map['timeOfDayInUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
