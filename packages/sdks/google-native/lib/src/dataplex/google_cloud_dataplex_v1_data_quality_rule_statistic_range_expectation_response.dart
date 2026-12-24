// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Evaluates whether the column aggregate statistic lies between a specified range.
class const GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationResponse({
  /// Optional. The maximum column statistic value allowed for a row to pass this validation.At least one of min_value and max_value need to be provided.
  required final pulumi.Input<String> maxValue,

  /// Optional. The minimum column statistic value allowed for a row to pass this validation.At least one of min_value and max_value need to be provided.
  required final pulumi.Input<String> minValue,

  /// Optional. The aggregate metric to evaluate.
  required final pulumi.Input<String> statistic,

  /// Optional. Whether column statistic needs to be strictly lesser than ('&lt;') the maximum, or if equality is allowed.Only relevant if a max_value has been defined. Default = false.
  required final pulumi.Input<bool> strictMaxEnabled,

  /// Optional. Whether column statistic needs to be strictly greater than ('&gt;') the minimum, or if equality is allowed.Only relevant if a min_value has been defined. Default = false.
  required final pulumi.Input<bool> strictMinEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxValue': maxValue,
      'minValue': minValue,
      'statistic': statistic,
      'strictMaxEnabled': strictMaxEnabled,
      'strictMinEnabled': strictMinEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeInput(map['maxValue'], pulumi.decodeString),
      minValue: pulumi.decodeInput(map['minValue'], pulumi.decodeString),
      statistic: pulumi.decodeInput(map['statistic'], pulumi.decodeString),
      strictMaxEnabled: pulumi.decodeInput(
        map['strictMaxEnabled'],
        pulumi.decodeBool,
      ),
      strictMinEnabled: pulumi.decodeInput(
        map['strictMinEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
