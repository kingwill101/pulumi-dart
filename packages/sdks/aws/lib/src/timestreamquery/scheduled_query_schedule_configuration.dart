// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryScheduleConfiguration({
  /// When to trigger the scheduled query run. This can be a cron expression or a rate expression.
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
