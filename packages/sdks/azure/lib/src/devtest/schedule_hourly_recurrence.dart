// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleHourlyRecurrence({
  /// Minutes of the hour the schedule will run.
  required final pulumi.Input<int> minute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minute': minute};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(minute: pulumi.decodeInput(map['minute'], pulumi.decodeInt));
  }
}
