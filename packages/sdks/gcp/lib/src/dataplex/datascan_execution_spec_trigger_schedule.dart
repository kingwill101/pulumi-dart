// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanExecutionSpecTriggerSchedule({
  /// Cron schedule for running scans periodically. This field is required for Schedule scans.
  required final pulumi.Input<String> cron,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cron': cron};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cron: pulumi.decodeInput(map['cron'], pulumi.decodeString));
  }
}
