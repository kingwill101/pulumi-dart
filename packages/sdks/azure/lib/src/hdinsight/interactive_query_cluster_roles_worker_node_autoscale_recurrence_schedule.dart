// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterRolesWorkerNodeAutoscaleRecurrenceSchedule({
  /// The days of the week to perform autoscale. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday` and `Sunday`.
  required final pulumi.Input<List<String>> days,

  /// The number of worker nodes to autoscale at the specified time.
  required final pulumi.Input<int> targetInstanceCount,

  /// The time of day to perform the autoscale in 24hour format.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': days,
      'targetInstanceCount': targetInstanceCount,
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeInput(
        map['days'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetInstanceCount: pulumi.decodeInput(
        map['targetInstanceCount'],
        pulumi.decodeInt,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
