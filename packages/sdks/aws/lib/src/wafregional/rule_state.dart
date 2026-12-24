// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_predicate.dart';

/// Input properties used for looking up and filtering Rule resources.
class const RuleState({
  /// ARN of the WAF Regional Rule.
  final pulumi.Input<String?>? arn,

  /// Name or description for the Amazon CloudWatch metric of this rule.
  final pulumi.Input<String?>? metricName,

  /// Name or description of the rule.
  final pulumi.Input<String?>? name,

  /// Objects to include in a rule. See `predicate` Block below for details.
  final pulumi.Input<List<RulePredicate>?>? predicates,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'metricName': ?metricName,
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
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeObjectList(value, RulePredicate.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
