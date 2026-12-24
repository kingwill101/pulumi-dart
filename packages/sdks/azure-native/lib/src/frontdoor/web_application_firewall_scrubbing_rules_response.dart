// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the contents of the log scrubbing rules.
class const WebApplicationFirewallScrubbingRulesResponse({
  /// The variable to be scrubbed from the logs.
  required final pulumi.Input<String> matchVariable,

  /// When matchVariable is a collection, operator used to specify which elements in the collection this rule applies to.
  final pulumi.Input<String?>? selector,

  /// When matchVariable is a collection, operate on the selector to specify which elements in the collection this rule applies to.
  required final pulumi.Input<String> selectorMatchOperator,

  /// Defines the state of a log scrubbing rule. Default value is enabled.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchVariable': matchVariable,
      'selector': ?selector,
      'selectorMatchOperator': selectorMatchOperator,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      selectorMatchOperator: pulumi.decodeInput(
        map['selectorMatchOperator'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
