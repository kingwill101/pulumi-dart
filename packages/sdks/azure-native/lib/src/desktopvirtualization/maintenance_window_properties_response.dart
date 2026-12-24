// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance window starting hour and day of week.
class const MaintenanceWindowPropertiesResponse({
  /// Day of the week.
  final pulumi.Input<String?>? dayOfWeek,

  /// The update start hour of the day. (0 - 23)
  final pulumi.Input<int?>? hour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfWeek': ?dayOfWeek, 'hour': ?hour};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeOptionalInput(
        map['dayOfWeek'],
        pulumi.decodeString,
      ),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
    );
  }
}
