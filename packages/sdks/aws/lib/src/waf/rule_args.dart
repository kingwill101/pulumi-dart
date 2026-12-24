// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_predicate.dart';

/// {@template pulumi_waf_rule_rule_args_doc}
/// The set of arguments for Rule.
/// {@endtemplate}
/// {@macro pulumi_waf_rule_rule_args_doc}
class const RuleArgs({
  /// Name or description for the Amazon CloudWatch metric of this rule. The name can contain only alphanumeric characters (A-Z, a-z, 0-9); the name can't contain whitespace.
  required final pulumi.Input<String> metricName,

  /// Name or description of the rule.
  final pulumi.Input<String?>? name,

  /// Objects to include in a rule. See `predicates` Block below for details.
  final pulumi.Input<List<RulePredicate>?>? predicates,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': metricName,
      'name': ?name,
      'predicates':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulePredicate>,
            List<Map<String, dynamic>>
          >(
            predicates,
            (value) =>
                pulumi.Input.encodeList<RulePredicate, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeObjectList(value, RulePredicate.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
