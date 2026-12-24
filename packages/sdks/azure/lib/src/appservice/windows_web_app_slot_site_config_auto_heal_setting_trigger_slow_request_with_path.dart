// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath({
  /// The number of Slow Requests in the time `interval` to trigger this rule.
  required final pulumi.Input<int> count,

  /// The time interval in the form `hh:mm:ss`.
  required final pulumi.Input<String> interval,

  /// The path for which this slow request rule applies.
  final pulumi.Input<String?>? path,

  /// The threshold of time passed to qualify as a Slow Request in `hh:mm:ss`.
  required final pulumi.Input<String> timeTaken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'interval': interval,
      'path': ?path,
      'timeTaken': timeTaken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      timeTaken: pulumi.decodeInput(map['timeTaken'], pulumi.decodeString),
    );
  }
}
