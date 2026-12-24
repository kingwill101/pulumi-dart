// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rate_based_rule_predicate.dart';

/// Input properties used for looking up and filtering RateBasedRule resources.
class const RateBasedRuleState({
  /// ARN of the WAF Regional Rate Based Rule.
  final pulumi.Input<String?>? arn,

  /// Name or description for the Amazon CloudWatch metric of this rule.
  final pulumi.Input<String?>? metricName,

  /// Name or description of the rule.
  final pulumi.Input<String?>? name,

  /// Objects to include in a rule. See `predicate` Block below for details.
  final pulumi.Input<List<RateBasedRulePredicate>?>? predicates,

  /// Valid value is IP.
  final pulumi.Input<String?>? rateKey,

  /// Maximum number of requests, which have an identical value in the field specified by the RateKey, allowed in a five-minute period. Minimum value is 100.
  final pulumi.Input<int?>? rateLimit,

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
            List<RateBasedRulePredicate>,
            List<Map<String, dynamic>>
          >(
            predicates,
            (value) =>
                pulumi.Input.encodeList<
                  RateBasedRulePredicate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rateKey': ?rateKey,
      'rateLimit': ?rateLimit,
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
        (value) =>
            pulumi.decodeObjectList(value, RateBasedRulePredicate.fromMap),
      ),
      rateKey: pulumi.decodeOptionalInput(map['rateKey'], pulumi.decodeString),
      rateLimit: pulumi.decodeOptionalInput(map['rateLimit'], pulumi.decodeInt),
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
