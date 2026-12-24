// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProfilingGroupProfilingStatusLatestAggregatedProfile({
  required final pulumi.Input<String> period,
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'period': period, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      period: pulumi.decodeInput(map['period'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
