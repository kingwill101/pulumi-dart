// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserAgentBlockingRulesResultConfiguration({
  /// The configuration target for this rule. You must set the target to `ua` for User Agent Blocking rules.
  required final pulumi.Input<String> target,

  /// The exact user agent string to match. This value will be compared to the received `User-Agent` HTTP header value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'target': target, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
