// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobScheduling({
  /// Maximum number of times per hour a driver may be restarted as a result of driver exiting with non-zero code before job is reported failed.
  required final pulumi.Input<int> maxFailuresPerHour,

  /// Maximum number of times in total a driver may be restarted as a result of driver exiting with non-zero code before job is reported failed.
  required final pulumi.Input<int> maxFailuresTotal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxFailuresPerHour': maxFailuresPerHour,
      'maxFailuresTotal': maxFailuresTotal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxFailuresPerHour: pulumi.decodeInput(
        map['maxFailuresPerHour'],
        pulumi.decodeInt,
      ),
      maxFailuresTotal: pulumi.decodeInput(
        map['maxFailuresTotal'],
        pulumi.decodeInt,
      ),
    );
  }
}
