// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorFirewallPolicyManagedRuleOverrideRuleExclusion({
  /// The variable type to be excluded. Possible values are `QueryStringArgNames`, `RequestBodyPostArgNames`, `RequestCookieNames`, `RequestHeaderNames`, `RequestBodyJsonArgNames`
  ///
  /// &gt; **Note:** `RequestBodyJsonArgNames` is only available on Default Rule Set (DRS) 2.0 or later
  required final pulumi.Input<String> matchVariable,

  /// Comparison operator to apply to the selector when specifying which elements in the collection this exclusion applies to. Possible values are: `Equals`, `Contains`, `StartsWith`, `EndsWith`, or `EqualsAny`.
  required final pulumi.Input<String> operator,

  /// Selector for the value in the `matchVariable` attribute this exclusion applies to.
  ///
  /// &gt; **Note:** `selector` must be set to `*` if `operator` is set to `EqualsAny`.
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchVariable': matchVariable,
      'operator': operator,
      'selector': selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
