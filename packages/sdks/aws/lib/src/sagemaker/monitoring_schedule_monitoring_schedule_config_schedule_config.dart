// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigScheduleConfig({
  /// A cron expression that describes details about the monitoring schedule. For example, and hourly schedule would be `cron(0 * ? * * *)`.
  required final pulumi.Input<String> scheduleExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheduleExpression': scheduleExpression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleExpression: pulumi.decodeInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
