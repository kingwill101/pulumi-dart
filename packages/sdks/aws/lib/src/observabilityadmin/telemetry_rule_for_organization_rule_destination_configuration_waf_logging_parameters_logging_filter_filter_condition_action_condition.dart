// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionActionCondition({
  /// WAF action to match against. Valid values: `ALLOW`, `BLOCK`, `COUNT`, `CAPTCHA`, `CHALLENGE`, `EXCLUDED_AS_COUNT`.
  required final pulumi.Input<String> action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(action: pulumi.decodeInput(map['action'], pulumi.decodeString));
  }
}
