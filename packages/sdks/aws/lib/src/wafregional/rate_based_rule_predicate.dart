// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RateBasedRulePredicate({
  /// Unique identifier for a predicate in the rule, such as Byte Match Set ID or IPSet ID.
  required final pulumi.Input<String> dataId,

  /// Set this to `false` if you want to allow, block, or count requests based on the settings in the specified `ByteMatchSet`, `IPSet`, `SqlInjectionMatchSet`, `XssMatchSet`, or `SizeConstraintSet`. For example, if an IPSet includes the IP address `192.0.2.44`, AWS WAF will allow or block requests based on that IP address. If set to `true`, AWS WAF will allow, block, or count requests based on all IP addresses _except_ `192.0.2.44`.
  required final pulumi.Input<bool> negated,

  /// Type of predicate in a rule. Valid values: `ByteMatch`, `GeoMatch`, `IPMatch`, `RegexMatch`, `SizeConstraint`, `SqlInjectionMatch`, or `XssMatch`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataId': dataId,
      'negated': negated,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataId: pulumi.decodeInput(map['dataId'], pulumi.decodeString),
      negated: pulumi.decodeInput(map['negated'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
