// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow certain variables to be scrubbed on WAF logs
class const WebApplicationFirewallScrubbingRules({
  /// The variable to be scrubbed from the logs.
  required final pulumi.Input<dynamic> matchVariable,

  /// When matchVariable is a collection, operator used to specify which elements in the collection this rule applies to.
  final pulumi.Input<String?>? selector,

  /// When matchVariable is a collection, operate on the selector to specify which elements in the collection this rule applies to.
  required final pulumi.Input<dynamic> selectorMatchOperator,

  /// Defines the state of log scrubbing rule. Default value is Enabled.
  final pulumi.Input<dynamic>? state,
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
      matchVariable: pulumi.decodeInput(map['matchVariable'], (value) => value),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      selectorMatchOperator: pulumi.decodeInput(
        map['selectorMatchOperator'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
