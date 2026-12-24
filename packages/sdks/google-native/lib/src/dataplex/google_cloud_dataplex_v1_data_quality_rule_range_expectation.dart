// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Evaluates whether each column value lies between a specified range.
class const GoogleCloudDataplexV1DataQualityRuleRangeExpectation({
  /// Optional. The maximum column value allowed for a row to pass this validation. At least one of min_value and max_value need to be provided.
  final pulumi.Input<String?>? maxValue,

  /// Optional. The minimum column value allowed for a row to pass this validation. At least one of min_value and max_value need to be provided.
  final pulumi.Input<String?>? minValue,

  /// Optional. Whether each value needs to be strictly lesser than ('&lt;') the maximum, or if equality is allowed.Only relevant if a max_value has been defined. Default = false.
  final pulumi.Input<bool?>? strictMaxEnabled,

  /// Optional. Whether each value needs to be strictly greater than ('&gt;') the minimum, or if equality is allowed.Only relevant if a min_value has been defined. Default = false.
  final pulumi.Input<bool?>? strictMinEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxValue': ?maxValue,
      'minValue': ?minValue,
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
