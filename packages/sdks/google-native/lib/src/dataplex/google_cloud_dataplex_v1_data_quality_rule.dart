// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_rule_range_expectation.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_regex_expectation.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_row_condition_expectation.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_set_expectation.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_statistic_range_expectation.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_table_condition_expectation.dart';

/// A rule captures data quality intent about a data source.
class const GoogleCloudDataplexV1DataQualityRule({
  /// Optional. The unnested column which this rule is evaluated against.
  final pulumi.Input<String?>? column,

  /// Optional. Description of the rule. The maximum length is 1,024 characters.
  final pulumi.Input<String?>? description,

  /// The dimension a rule belongs to. Results are also aggregated at the dimension level. Supported dimensions are "COMPLETENESS", "ACCURACY", "CONSISTENCY", "VALIDITY", "UNIQUENESS", "INTEGRITY"
  required final pulumi.Input<String> dimension,

  /// Optional. Rows with null values will automatically fail a rule, unless ignore_null is true. In that case, such null rows are trivially considered passing.This field is only valid for row-level type rules.
  final pulumi.Input<bool?>? ignoreNull,

  /// Optional. A mutable name for the rule. The name must contain only letters (a-z, A-Z), numbers (0-9), or hyphens (-). The maximum length is 63 characters. Must start with a letter. Must end with a number or a letter.
  final pulumi.Input<String?>? name,

  /// Row-level rule which evaluates whether each column value is null.
  final pulumi.Input<Map<String, dynamic>?>? nonNullExpectation,

  /// Row-level rule which evaluates whether each column value lies between a specified range.
  final pulumi.Input<GoogleCloudDataplexV1DataQualityRuleRangeExpectation?>?
  rangeExpectation,

  /// Row-level rule which evaluates whether each column value matches a specified regex.
  final pulumi.Input<GoogleCloudDataplexV1DataQualityRuleRegexExpectation?>?
  regexExpectation,

  /// Row-level rule which evaluates whether each row in a table passes the specified condition.
  final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleRowConditionExpectation?
  >?
  rowConditionExpectation,

  /// Row-level rule which evaluates whether each column value is contained by a specified set.
  final pulumi.Input<GoogleCloudDataplexV1DataQualityRuleSetExpectation?>?
  setExpectation,

  /// Aggregate rule which evaluates whether the column aggregate statistic lies between a specified range.
  final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectation?
  >?
  statisticRangeExpectation,

  /// Aggregate rule which evaluates whether the provided expression is true for a table.
  final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleTableConditionExpectation?
  >?
  tableConditionExpectation,

  /// Optional. The minimum ratio of passing_rows / total_rows required to pass this rule, with a range of 0.0, 1.0.0 indicates default value (i.e. 1.0).This field is only valid for row-level type rules.
  final pulumi.Input<double?>? threshold,

  /// Row-level rule which evaluates whether each column value is unique.
  final pulumi.Input<Map<String, dynamic>?>? uniquenessExpectation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': ?column,
      'description': ?description,
      'dimension': dimension,
      'ignoreNull': ?ignoreNull,
      'name': ?name,
      'nonNullExpectation': ?nonNullExpectation,
      'rangeExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleRangeExpectation,
            Map<String, dynamic>
          >(rangeExpectation, (value) => value.toMap()),
      'regexExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleRegexExpectation,
            Map<String, dynamic>
          >(regexExpectation, (value) => value.toMap()),
      'rowConditionExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleRowConditionExpectation,
            Map<String, dynamic>
          >(rowConditionExpectation, (value) => value.toMap()),
      'setExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleSetExpectation,
            Map<String, dynamic>
          >(setExpectation, (value) => value.toMap()),
      'statisticRangeExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectation,
            Map<String, dynamic>
          >(statisticRangeExpectation, (value) => value.toMap()),
      'tableConditionExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleTableConditionExpectation,
            Map<String, dynamic>
          >(tableConditionExpectation, (value) => value.toMap()),
      'threshold': ?threshold,
      'uniquenessExpectation': ?uniquenessExpectation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeOptionalInput(map['column'], pulumi.decodeString),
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
        GoogleCloudDataplexV1DataQualityRuleRangeExpectation.fromMap,
      ),
      regexExpectation: pulumi.decodeOptionalObjectInput(
        map['regexExpectation'],
        GoogleCloudDataplexV1DataQualityRuleRegexExpectation.fromMap,
      ),
      rowConditionExpectation: pulumi.decodeOptionalObjectInput(
        map['rowConditionExpectation'],
        GoogleCloudDataplexV1DataQualityRuleRowConditionExpectation.fromMap,
      ),
      setExpectation: pulumi.decodeOptionalObjectInput(
        map['setExpectation'],
        GoogleCloudDataplexV1DataQualityRuleSetExpectation.fromMap,
      ),
      statisticRangeExpectation: pulumi.decodeOptionalObjectInput(
        map['statisticRangeExpectation'],
        GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectation.fromMap,
      ),
      tableConditionExpectation: pulumi.decodeOptionalObjectInput(
        map['tableConditionExpectation'],
        GoogleCloudDataplexV1DataQualityRuleTableConditionExpectation.fromMap,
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
