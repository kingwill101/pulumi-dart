// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'page_rule_actions.dart';

/// {@template pulumi_index_page_rule_page_rule_args_doc}
/// The set of arguments for PageRule.
/// {@endtemplate}
/// {@macro pulumi_index_page_rule_page_rule_args_doc}
class const PageRuleArgs({
  required final pulumi.Input<PageRuleActions> actions,

  /// The priority of the rule, used to define which Page Rule is processed
  /// over another. A higher number indicates a higher priority. For example,
  /// if you have a catch-all Page Rule (rule A: `/images/*`) but want a more
  /// specific Page Rule to take precedence (rule B: `/images/special/*`),
  /// specify a higher priority for rule B so it overrides rule A.
  final pulumi.Input<int?>? priority,

  /// The status of the Page Rule.
  /// Available values: "active", "disabled".
  final pulumi.Input<String?>? status,
  required final pulumi.Input<String> target,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<PageRuleActions, Map<String, dynamic>>(
            actions,
            (value) => value.toMap(),
          ),
      'priority': ?priority,
      'status': ?status,
      'target': target,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        PageRuleActions.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
