// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow to exclude some variable satisfy the condition for the WAF check.
class const ApplicationGatewayFirewallExclusionResponse({
  /// The variable to be excluded.
  required final pulumi.Input<String> matchVariable,

  /// When matchVariable is a collection, operator used to specify which elements in the collection this exclusion applies to.
  required final pulumi.Input<String> selector,

  /// When matchVariable is a collection, operate on the selector to specify which elements in the collection this exclusion applies to.
  required final pulumi.Input<String> selectorMatchOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchVariable': matchVariable,
      'selector': selector,
      'selectorMatchOperator': selectorMatchOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
      selectorMatchOperator: pulumi.decodeInput(
        map['selectorMatchOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
