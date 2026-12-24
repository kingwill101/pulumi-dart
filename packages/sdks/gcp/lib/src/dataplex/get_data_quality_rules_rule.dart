// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_quality_rules_rule_range_expectation.dart';
import 'get_data_quality_rules_rule_regex_expectation.dart';
import 'get_data_quality_rules_rule_row_condition_expectation.dart';
import 'get_data_quality_rules_rule_set_expectation.dart';
import 'get_data_quality_rules_rule_sql_assertion.dart';
import 'get_data_quality_rules_rule_statistic_range_expectation.dart';
import 'get_data_quality_rules_rule_table_condition_expectation.dart';

class const GetDataQualityRulesRule({
  /// The unnested column which this rule is evaluated against.
  required final pulumi.Input<String> column,

  /// Description of the rule. (The maximum length is 1,024 characters.)
  required final pulumi.Input<String> description,

  /// The dimension a rule belongs to. Supported dimensions are "COMPLETENESS", "ACCURACY", "CONSISTENCY", "VALIDITY", "UNIQUENESS", "FRESHNESS", "VOLUME"
  required final pulumi.Input<String> dimension,

  /// Rows with null values will automatically fail a rule, unless ignoreNull is true. In that case, such null rows are trivially considered passing.
  /// This field is only valid for the following type of rules: RangeExpectation, RegexExpectation, SetExpectation, UniquenessExpectation
  required final pulumi.Input<bool> ignoreNull,

  /// A mutable name for the rule.
  /// The name must contain only letters (a-z, A-Z), numbers (0-9), or hyphens (-).
  /// The maximum length is 63 characters.
  /// Must start with a letter.
  /// Must end with a number or a letter.
  required final pulumi.Input<String> name,

  /// Row-level rule which evaluates whether each column value is null.
  required final pulumi.Input<List<Map<String, dynamic>>> nonNullExpectations,

  /// Row-level rule which evaluates whether each column value lies between a specified range.
  required final pulumi.Input<List<GetDataQualityRulesRuleRangeExpectation>>
  rangeExpectations,

  /// Row-level rule which evaluates whether each column value matches a specified regex.
  required final pulumi.Input<List<GetDataQualityRulesRuleRegexExpectation>>
  regexExpectations,

  /// Row-level rule which evaluates whether each row in a table passes the specified condition.
  required final pulumi.Input<
    List<GetDataQualityRulesRuleRowConditionExpectation>
  >
  rowConditionExpectations,

  /// Row-level rule which evaluates whether each column value is contained by a specified set.
  required final pulumi.Input<List<GetDataQualityRulesRuleSetExpectation>>
  setExpectations,

  /// Aggregate rule which evaluates the number of rows returned for the provided statement. If any rows are returned, this rule fails.
  required final pulumi.Input<List<GetDataQualityRulesRuleSqlAssertion>>
  sqlAssertions,

  /// Aggregate rule which evaluates whether the column aggregate statistic lies between a specified range.
  required final pulumi.Input<
    List<GetDataQualityRulesRuleStatisticRangeExpectation>
  >
  statisticRangeExpectations,

  /// Whether the Rule is active or suspended. Default is false.
  required final pulumi.Input<bool> suspended,

  /// Aggregate rule which evaluates whether the provided expression is true for a table.
  required final pulumi.Input<
    List<GetDataQualityRulesRuleTableConditionExpectation>
  >
  tableConditionExpectations,

  /// The minimum ratio of passingRows / totalRows required to pass this rule, with a range of [0.0, 1.0]. 0 indicates default value (i.e. 1.0). This field is only valid for row-level type rules.
  required final pulumi.Input<double> threshold,

  /// Row-level rule which evaluates whether each column value is unique.
  required final pulumi.Input<List<Map<String, dynamic>>>
  uniquenessExpectations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'description': description,
      'dimension': dimension,
      'ignoreNull': ignoreNull,
      'name': name,
      'nonNullExpectations': nonNullExpectations,
      'rangeExpectations':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleRangeExpectation>,
            List<Map<String, dynamic>>
          >(
            rangeExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleRangeExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regexExpectations':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleRegexExpectation>,
            List<Map<String, dynamic>>
          >(
            regexExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleRegexExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowConditionExpectations':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleRowConditionExpectation>,
            List<Map<String, dynamic>>
          >(
            rowConditionExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleRowConditionExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'setExpectations':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleSetExpectation>,
            List<Map<String, dynamic>>
          >(
            setExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleSetExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sqlAssertions':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleSqlAssertion>,
            List<Map<String, dynamic>>
          >(
            sqlAssertions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleSqlAssertion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statisticRangeExpectations':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleStatisticRangeExpectation>,
            List<Map<String, dynamic>>
          >(
            statisticRangeExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleStatisticRangeExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'suspended': suspended,
      'tableConditionExpectations':
          pulumi.Input.mapInputValue<
            List<GetDataQualityRulesRuleTableConditionExpectation>,
            List<Map<String, dynamic>>
          >(
            tableConditionExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataQualityRulesRuleTableConditionExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threshold': threshold,
      'uniquenessExpectations': uniquenessExpectations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeString),
      ignoreNull: pulumi.decodeInput(map['ignoreNull'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nonNullExpectations: pulumi.decodeInput(
        map['nonNullExpectations'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      rangeExpectations: pulumi.decodeInput(
        map['rangeExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleRangeExpectation.fromMap,
        ),
      ),
      regexExpectations: pulumi.decodeInput(
        map['regexExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleRegexExpectation.fromMap,
        ),
      ),
      rowConditionExpectations: pulumi.decodeInput(
        map['rowConditionExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleRowConditionExpectation.fromMap,
        ),
      ),
      setExpectations: pulumi.decodeInput(
        map['setExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleSetExpectation.fromMap,
        ),
      ),
      sqlAssertions: pulumi.decodeInput(
        map['sqlAssertions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleSqlAssertion.fromMap,
        ),
      ),
      statisticRangeExpectations: pulumi.decodeInput(
        map['statisticRangeExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleStatisticRangeExpectation.fromMap,
        ),
      ),
      suspended: pulumi.decodeInput(map['suspended'], pulumi.decodeBool),
      tableConditionExpectations: pulumi.decodeInput(
        map['tableConditionExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataQualityRulesRuleTableConditionExpectation.fromMap,
        ),
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      uniquenessExpectations: pulumi.decodeInput(
        map['uniquenessExpectations'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
    );
  }
}
