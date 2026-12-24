// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Job scheduling options.
class const JobSchedulingResponseDataprocV1beta2({
  /// Optional. Maximum number of times per hour a driver may be restarted as a result of driver terminating with non-zero code before job is reported failed.A job may be reported as thrashing if driver exits with non-zero code 4 times within 10 minute window.Maximum value is 10.
  required final pulumi.Input<int> maxFailuresPerHour,

  /// Optional. Maximum number of times in total a driver may be restarted as a result of driver exiting with non-zero code before job is reported failed. Maximum value is 240.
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
