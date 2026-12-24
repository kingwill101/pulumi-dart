// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHostPoolScheduledAgentUpdateSchedule({
  /// The day of the week on which agent updates should be performed.
  required final pulumi.Input<String> dayOfWeek,

  /// The hour of day the update window should start.
  required final pulumi.Input<int> hourOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfWeek': dayOfWeek, 'hourOfDay': hourOfDay};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      hourOfDay: pulumi.decodeInput(map['hourOfDay'], pulumi.decodeInt),
    );
  }
}
