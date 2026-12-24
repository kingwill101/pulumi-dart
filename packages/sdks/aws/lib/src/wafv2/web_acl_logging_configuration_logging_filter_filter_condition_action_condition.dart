// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclLoggingConfigurationLoggingFilterFilterConditionActionCondition({
  /// Action setting that a log record must contain in order to meet the condition. Valid values for `action` are `ALLOW`, `BLOCK`, `COUNT`, `CAPTCHA`, `CHALLENGE` and `EXCLUDED_AS_COUNT`.
  required final pulumi.Input<String> action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(action: pulumi.decodeInput(map['action'], pulumi.decodeString));
  }
}
