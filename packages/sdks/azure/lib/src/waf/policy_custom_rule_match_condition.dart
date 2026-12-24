// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_custom_rule_match_condition_match_variable.dart';

class const PolicyCustomRuleMatchCondition({
  /// A list of match values. This is **Required** when the `operator` is not `Any`.
  final pulumi.Input<List<String>?>? matchValues,

  /// One or more `matchVariables` blocks as defined below.
  required final pulumi.Input<List<PolicyCustomRuleMatchConditionMatchVariable>>
  matchVariables,

  /// Describes if this is negate condition or not
  final pulumi.Input<bool?>? negationCondition,

  /// Describes operator to be matched. Possible values are `Any`, `IPMatch`, `GeoMatch`, `Equal`, `Contains`, `LessThan`, `GreaterThan`, `LessThanOrEqual`, `GreaterThanOrEqual`, `BeginsWith`, `EndsWith` and `Regex`.
  required final pulumi.Input<String> operator,

  /// A list of transformations to do before the match is attempted. Possible values are `HtmlEntityDecode`, `Lowercase`, `RemoveNulls`, `Trim`, `Uppercase`, `UrlDecode` and `UrlEncode`.
  final pulumi.Input<List<String>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': ?matchValues,
      'matchVariables':
          pulumi.Input.mapInputValue<
            List<PolicyCustomRuleMatchConditionMatchVariable>,
            List<Map<String, dynamic>>
          >(
            matchVariables,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyCustomRuleMatchConditionMatchVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'negationCondition': ?negationCondition,
      'operator': operator,
      'transforms': ?transforms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValues: pulumi.decodeOptionalInput(
        map['matchValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchVariables: pulumi.decodeInput(
        map['matchVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyCustomRuleMatchConditionMatchVariable.fromMap,
        ),
      ),
      negationCondition: pulumi.decodeOptionalInput(
        map['negationCondition'],
        pulumi.decodeBool,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
