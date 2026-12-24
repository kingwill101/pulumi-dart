// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_rule_range_expectation_response.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_regex_expectation_response.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_row_condition_expectation_response.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_set_expectation_response.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_statistic_range_expectation_response.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_table_condition_expectation_response.dart';

/// A rule captures data quality intent about a data source.
class const GoogleCloudDataplexV1DataQualityRuleResponse({
  /// Optional. The unnested column which this rule is evaluated against.
  required final pulumi.Input<String> column,

  /// Optional. Description of the rule. The maximum length is 1,024 characters.
  required final pulumi.Input<String> description,

  /// The dimension a rule belongs to. Results are also aggregated at the dimension level. Supported dimensions are "COMPLETENESS", "ACCURACY", "CONSISTENCY", "VALIDITY", "UNIQUENESS", "INTEGRITY"
  required final pulumi.Input<String> dimension,

  /// Optional. Rows with null values will automatically fail a rule, unless ignore_null is true. In that case, such null rows are trivially considered passing.This field is only valid for row-level type rules.
  required final pulumi.Input<bool> ignoreNull,

  /// Optional. A mutable name for the rule. The name must contain only letters (a-z, A-Z), numbers (0-9), or hyphens (-). The maximum length is 63 characters. Must start with a letter. Must end with a number or a letter.
  required final pulumi.Input<String> name,

  /// Row-level rule which evaluates whether each column value is null.
  required final pulumi.Input<Map<String, dynamic>> nonNullExpectation,

  /// Row-level rule which evaluates whether each column value lies between a specified range.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleRangeExpectationResponse
  >
  rangeExpectation,

  /// Row-level rule which evaluates whether each column value matches a specified regex.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleRegexExpectationResponse
  >
  regexExpectation,

  /// Row-level rule which evaluates whether each row in a table passes the specified condition.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleRowConditionExpectationResponse
  >
  rowConditionExpectation,

  /// Row-level rule which evaluates whether each column value is contained by a specified set.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleSetExpectationResponse
  >
  setExpectation,

  /// Aggregate rule which evaluates whether the column aggregate statistic lies between a specified range.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationResponse
  >
  statisticRangeExpectation,

  /// Aggregate rule which evaluates whether the provided expression is true for a table.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleTableConditionExpectationResponse
  >
  tableConditionExpectation,

  /// Optional. The minimum ratio of passing_rows / total_rows required to pass this rule, with a range of 0.0, 1.0.0 indicates default value (i.e. 1.0).This field is only valid for row-level type rules.
  required final pulumi.Input<double> threshold,

  /// Row-level rule which evaluates whether each column value is unique.
  required final pulumi.Input<Map<String, dynamic>> uniquenessExpectation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': column,
      'description': description,
      'dimension': dimension,
      'ignoreNull': ignoreNull,
      'name': name,
      'nonNullExpectation': nonNullExpectation,
      'rangeExpectation':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityRuleRangeExpectationResponse,
            Map<String, dynamic>
          >(rangeExpectation, (value) => value.toMap()),
      'regexExpectation':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityRuleRegexExpectationResponse,
            Map<String, dynamic>
          >(regexExpectation, (value) => value.toMap()),
      'rowConditionExpectation':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityRuleRowConditionExpectationResponse,
            Map<String, dynamic>
          >(rowConditionExpectation, (value) => value.toMap()),
      'setExpectation':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityRuleSetExpectationResponse,
            Map<String, dynamic>
          >(setExpectation, (value) => value.toMap()),
      'statisticRangeExpectation':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationResponse,
            Map<String, dynamic>
          >(statisticRangeExpectation, (value) => value.toMap()),
      'tableConditionExpectation':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityRuleTableConditionExpectationResponse,
            Map<String, dynamic>
          >(tableConditionExpectation, (value) => value.toMap()),
      'threshold': threshold,
      'uniquenessExpectation': uniquenessExpectation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeString),
      ignoreNull: pulumi.decodeInput(map['ignoreNull'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nonNullExpectation: pulumi.decodeInput(
        map['nonNullExpectation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rangeExpectation: pulumi.decodeObjectInput(
        map['rangeExpectation'],
        GoogleCloudDataplexV1DataQualityRuleRangeExpectationResponse.fromMap,
      ),
      regexExpectation: pulumi.decodeObjectInput(
        map['regexExpectation'],
        GoogleCloudDataplexV1DataQualityRuleRegexExpectationResponse.fromMap,
      ),
      rowConditionExpectation: pulumi.decodeObjectInput(
        map['rowConditionExpectation'],
        GoogleCloudDataplexV1DataQualityRuleRowConditionExpectationResponse
            .fromMap,
      ),
      setExpectation: pulumi.decodeObjectInput(
        map['setExpectation'],
        GoogleCloudDataplexV1DataQualityRuleSetExpectationResponse.fromMap,
      ),
      statisticRangeExpectation: pulumi.decodeObjectInput(
        map['statisticRangeExpectation'],
        GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationResponse
            .fromMap,
      ),
      tableConditionExpectation: pulumi.decodeObjectInput(
        map['tableConditionExpectation'],
        GoogleCloudDataplexV1DataQualityRuleTableConditionExpectationResponse
            .fromMap,
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      uniquenessExpectation: pulumi.decodeInput(
        map['uniquenessExpectation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
