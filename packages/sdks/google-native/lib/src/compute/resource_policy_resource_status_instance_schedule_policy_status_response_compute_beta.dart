// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourcePolicyResourceStatusInstanceSchedulePolicyStatusResponseComputeBeta({
  /// The last time the schedule successfully ran. The timestamp is an RFC3339 string.
  required final pulumi.Input<String> lastRunStartTime,

  /// The next time the schedule is planned to run. The actual time might be slightly different. The timestamp is an RFC3339 string.
  required final pulumi.Input<String> nextRunStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRunStartTime': lastRunStartTime,
      'nextRunStartTime': nextRunStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRunStartTime: pulumi.decodeInput(
        map['lastRunStartTime'],
        pulumi.decodeString,
      ),
      nextRunStartTime: pulumi.decodeInput(
        map['nextRunStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
