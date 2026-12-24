// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Start time of a 30-minute weekly maintenance window.
class const AmlFilesystemResponseMaintenanceWindow({
  /// Day of the week on which the maintenance window will occur.
  final pulumi.Input<String?>? dayOfWeek,

  /// The time of day (in UTC) to start the maintenance window.
  final pulumi.Input<String?>? timeOfDayUTC,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': ?dayOfWeek,
      'timeOfDayUTC': ?timeOfDayUTC,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeOptionalInput(
        map['dayOfWeek'],
        pulumi.decodeString,
      ),
      timeOfDayUTC: pulumi.decodeOptionalInput(
        map['timeOfDayUTC'],
        pulumi.decodeString,
      ),
    );
  }
}
