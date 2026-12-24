// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_quality_spec_rule_debug_query.dart';
import 'datascan_data_quality_spec_rule_range_expectation.dart';
import 'datascan_data_quality_spec_rule_regex_expectation.dart';
import 'datascan_data_quality_spec_rule_row_condition_expectation.dart';
import 'datascan_data_quality_spec_rule_set_expectation.dart';
import 'datascan_data_quality_spec_rule_sql_assertion.dart';
import 'datascan_data_quality_spec_rule_statistic_range_expectation.dart';
import 'datascan_data_quality_spec_rule_table_condition_expectation.dart';
import 'datascan_data_quality_spec_rule_template_reference.dart';

class const DatascanDataQualitySpecRule({
  /// Map of attribute name and value linked to the rule.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// The unnested column which this rule is evaluated against.
  final pulumi.Input<String?>? column,

  /// Specifies the debug queries for this rule.
  /// Currently, only one query is supported, but this may be expanded in the future.
  /// Structure is documented below.
  final pulumi.Input<List<DatascanDataQualitySpecRuleDebugQuery>?>?
  debugQueries,

  /// Description of the rule.
  /// The maximum length is 1,024 characters.
  final pulumi.Input<String?>? description,

  /// The dimension name a rule belongs to. Custom dimension name is supported with all uppercase letters and maximum length of 30 characters.
  required final pulumi.Input<String> dimension,

  /// Rows with null values will automatically fail a rule, unless ignoreNull is true. In that case, such null rows are trivially considered passing. Only applicable to ColumnMap rules.
  final pulumi.Input<bool?>? ignoreNull,

  /// A mutable name for the rule.
  /// The name must contain only letters (a-z, A-Z), numbers (0-9), or hyphens (-).
  /// The maximum length is 63 characters.
  /// Must start with a letter.
  /// Must end with a number or a letter.
  final pulumi.Input<String?>? name,

  /// ColumnMap rule which evaluates whether each column value is null.
  final pulumi.Input<Map<String, dynamic>?>? nonNullExpectation,

  /// ColumnMap rule which evaluates whether each column value lies between a specified range.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleRangeExpectation?>?
  rangeExpectation,

  /// ColumnMap rule which evaluates whether each column value matches a specified regex.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleRegexExpectation?>?
  regexExpectation,

  /// Table rule which evaluates whether each row passes the specified condition.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleRowConditionExpectation?>?
  rowConditionExpectation,

  /// ColumnMap rule which evaluates whether each column value is contained by a specified set.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleSetExpectation?>?
  setExpectation,

  /// Table rule which evaluates whether any row matches invalid state.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleSqlAssertion?>? sqlAssertion,

  /// ColumnAggregate rule which evaluates whether the column aggregate statistic lies between a specified range.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleStatisticRangeExpectation?>?
  statisticRangeExpectation,

  /// Whether the Rule is active or suspended. Default = false.
  final pulumi.Input<bool?>? suspended,

  /// Table rule which evaluates whether the provided expression is true.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleTableConditionExpectation?>?
  tableConditionExpectation,

  /// Aggregate rule which references a rule template and provides the parameters to be substituted in the template.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecRuleTemplateReference?>?
  templateReference,

  /// The minimum ratio of passingRows / totalRows required to pass this rule, with a range of [0.0, 1.0]. 0 indicates default value (i.e. 1.0).
  final pulumi.Input<double?>? threshold,

  /// Row-level rule which evaluates whether each column value is unique.
  final pulumi.Input<Map<String, dynamic>?>? uniquenessExpectation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'column': ?column,
      'debugQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatascanDataQualitySpecRuleDebugQuery>,
            List<Map<String, dynamic>>
          >(
            debugQueries,
            (value) =>
                pulumi.Input.encodeList<
                  DatascanDataQualitySpecRuleDebugQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'dimension': dimension,
      'ignoreNull': ?ignoreNull,
      'name': ?name,
      'nonNullExpectation': ?nonNullExpectation,
      'rangeExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleRangeExpectation,
            Map<String, dynamic>
          >(rangeExpectation, (value) => value.toMap()),
      'regexExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleRegexExpectation,
            Map<String, dynamic>
          >(regexExpectation, (value) => value.toMap()),
      'rowConditionExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleRowConditionExpectation,
            Map<String, dynamic>
          >(rowConditionExpectation, (value) => value.toMap()),
      'setExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleSetExpectation,
            Map<String, dynamic>
          >(setExpectation, (value) => value.toMap()),
      'sqlAssertion':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleSqlAssertion,
            Map<String, dynamic>
          >(sqlAssertion, (value) => value.toMap()),
      'statisticRangeExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleStatisticRangeExpectation,
            Map<String, dynamic>
          >(statisticRangeExpectation, (value) => value.toMap()),
      'suspended': ?suspended,
      'tableConditionExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleTableConditionExpectation,
            Map<String, dynamic>
          >(tableConditionExpectation, (value) => value.toMap()),
      'templateReference':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecRuleTemplateReference,
            Map<String, dynamic>
          >(templateReference, (value) => value.toMap()),
      'threshold': ?threshold,
      'uniquenessExpectation': ?uniquenessExpectation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      column: pulumi.decodeOptionalInput(map['column'], pulumi.decodeString),
      debugQueries: pulumi.decodeOptionalInput(
        map['debugQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          DatascanDataQualitySpecRuleDebugQuery.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeString),
      ignoreNull: pulumi.decodeOptionalInput(
        map['ignoreNull'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nonNullExpectation: pulumi.decodeOptionalInput(
        map['nonNullExpectation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rangeExpectation: pulumi.decodeOptionalObjectInput(
        map['rangeExpectation'],
        DatascanDataQualitySpecRuleRangeExpectation.fromMap,
      ),
      regexExpectation: pulumi.decodeOptionalObjectInput(
        map['regexExpectation'],
        DatascanDataQualitySpecRuleRegexExpectation.fromMap,
      ),
      rowConditionExpectation: pulumi.decodeOptionalObjectInput(
        map['rowConditionExpectation'],
        DatascanDataQualitySpecRuleRowConditionExpectation.fromMap,
      ),
      setExpectation: pulumi.decodeOptionalObjectInput(
        map['setExpectation'],
        DatascanDataQualitySpecRuleSetExpectation.fromMap,
      ),
      sqlAssertion: pulumi.decodeOptionalObjectInput(
        map['sqlAssertion'],
        DatascanDataQualitySpecRuleSqlAssertion.fromMap,
      ),
      statisticRangeExpectation: pulumi.decodeOptionalObjectInput(
        map['statisticRangeExpectation'],
        DatascanDataQualitySpecRuleStatisticRangeExpectation.fromMap,
      ),
      suspended: pulumi.decodeOptionalInput(
        map['suspended'],
        pulumi.decodeBool,
      ),
      tableConditionExpectation: pulumi.decodeOptionalObjectInput(
        map['tableConditionExpectation'],
        DatascanDataQualitySpecRuleTableConditionExpectation.fromMap,
      ),
      templateReference: pulumi.decodeOptionalObjectInput(
        map['templateReference'],
        DatascanDataQualitySpecRuleTemplateReference.fromMap,
      ),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeNumber,
      ),
      uniquenessExpectation: pulumi.decodeOptionalInput(
        map['uniquenessExpectation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
