// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexing_rule_rule.dart';

/// {@template pulumi_xray_indexing_rule_indexing_rule_args_doc}
/// The set of arguments for IndexingRule.
/// {@endtemplate}
/// {@macro pulumi_xray_indexing_rule_indexing_rule_args_doc}
class const IndexingRuleArgs({
  /// Indexing rule name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule configuration. See `rule` Block below.
  required final pulumi.Input<IndexingRuleRule> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'rule':
          pulumi.Input.mapInputValue<IndexingRuleRule, Map<String, dynamic>>(
            rule,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeObjectInput(map['rule'], IndexingRuleRule.fromMap),
    );
  }
}
