// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexing_rule_rule.dart';

/// Input properties used for looking up and filtering IndexingRule resources.
class const IndexingRuleState({
  /// Indexing rule name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule configuration. See `rule` Block below.
  final pulumi.Input<IndexingRuleRule?>? rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingRuleRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        IndexingRuleRule.fromMap,
      ),
    );
  }
}
