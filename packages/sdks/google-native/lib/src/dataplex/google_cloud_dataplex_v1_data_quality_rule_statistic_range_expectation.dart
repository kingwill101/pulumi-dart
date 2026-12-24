// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_rule_statistic_range_expectation_statistic.dart';

/// Evaluates whether the column aggregate statistic lies between a specified range.
class const GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectation({
  /// Optional. The maximum column statistic value allowed for a row to pass this validation.At least one of min_value and max_value need to be provided.
  final pulumi.Input<String?>? maxValue,

  /// Optional. The minimum column statistic value allowed for a row to pass this validation.At least one of min_value and max_value need to be provided.
  final pulumi.Input<String?>? minValue,

  /// Optional. The aggregate metric to evaluate.
  final pulumi.Input<
    GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationStatistic?
  >?
  statistic,

  /// Optional. Whether column statistic needs to be strictly lesser than ('&lt;') the maximum, or if equality is allowed.Only relevant if a max_value has been defined. Default = false.
  final pulumi.Input<bool?>? strictMaxEnabled,

  /// Optional. Whether column statistic needs to be strictly greater than ('&gt;') the minimum, or if equality is allowed.Only relevant if a min_value has been defined. Default = false.
  final pulumi.Input<bool?>? strictMinEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxValue': ?maxValue,
      'minValue': ?minValue,
      'statistic':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationStatistic,
            String
          >(statistic, (value) => value.wireValue),
      'strictMaxEnabled': ?strictMaxEnabled,
      'strictMinEnabled': ?strictMinEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeString,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeString,
      ),
      statistic: pulumi.decodeEnumOptionalInput(
        map['statistic'],
        GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationStatistic
            .fromValue,
      ),
      strictMaxEnabled: pulumi.decodeOptionalInput(
        map['strictMaxEnabled'],
        pulumi.decodeBool,
      ),
      strictMinEnabled: pulumi.decodeOptionalInput(
        map['strictMinEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
