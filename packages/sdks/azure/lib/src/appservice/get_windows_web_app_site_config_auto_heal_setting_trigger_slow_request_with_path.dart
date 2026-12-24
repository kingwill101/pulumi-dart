// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath({
  /// The number of occurrences of the defined `statusCode` in the specified `interval` on which to trigger this rule.
  required final pulumi.Input<int> count,

  /// The time interval in the form `hh:mm:ss`.
  required final pulumi.Input<String> interval,

  /// The path to which this rule status code applies.
  required final pulumi.Input<String> path,

  /// (Required) The threshold of time passed to qualify as a Slow Request in `hh:mm:ss`.
  required final pulumi.Input<String> timeTaken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'interval': interval,
      'path': path,
      'timeTaken': timeTaken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      timeTaken: pulumi.decodeInput(map['timeTaken'], pulumi.decodeString),
    );
  }
}
