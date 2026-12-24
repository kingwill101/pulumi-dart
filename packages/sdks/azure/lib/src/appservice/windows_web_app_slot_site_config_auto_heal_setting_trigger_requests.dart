// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotSiteConfigAutoHealSettingTriggerRequests({
  /// The number of requests in the specified `interval` to trigger this rule.
  required final pulumi.Input<int> count,

  /// The interval in `hh:mm:ss`.
  required final pulumi.Input<String> interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'interval': interval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
    );
  }
}
