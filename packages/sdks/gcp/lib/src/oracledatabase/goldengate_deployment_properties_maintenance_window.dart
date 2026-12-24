// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesMaintenanceWindow({
  /// Possible values:
  /// MONDAY
  /// TUESDAY
  /// WEDNESDAY
  /// THURSDAY
  /// FRIDAY
  /// SATURDAY
  /// SUNDAY
  required final pulumi.Input<String> day,

  /// Start hour for maintenance period. Hour is in UTC.
  required final pulumi.Input<int> startHour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'startHour': startHour};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      startHour: pulumi.decodeInput(map['startHour'], pulumi.decodeInt),
    );
  }
}
