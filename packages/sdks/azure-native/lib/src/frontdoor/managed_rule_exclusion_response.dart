// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exclude variables from managed rule evaluation.
class const ManagedRuleExclusionResponse({
  /// The variable type to be excluded.
  required final pulumi.Input<String> matchVariable,

  /// Selector value for which elements in the collection this exclusion applies to.
  required final pulumi.Input<String> selector,

  /// Comparison operator to apply to the selector when specifying which elements in the collection this exclusion applies to.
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
