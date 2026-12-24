// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataQualitySpecRuleStatisticRangeExpectation({
  /// The maximum column statistic value allowed for a row to pass this validation.
  /// At least one of minValue and maxValue need to be provided.
  final pulumi.Input<String?>? maxValue,

  /// The minimum column statistic value allowed for a row to pass this validation.
  /// At least one of minValue and maxValue need to be provided.
  final pulumi.Input<String?>? minValue,

  /// column statistics.
  /// Possible values are: `STATISTIC_UNDEFINED`, `MEAN`, `MIN`, `MAX`.
  required final pulumi.Input<String> statistic,

  /// Whether column statistic needs to be strictly lesser than ('&lt;') the maximum, or if equality is allowed.
  /// Only relevant if a maxValue has been defined. Default = false.
  final pulumi.Input<bool?>? strictMaxEnabled,

  /// Whether column statistic needs to be strictly greater than ('&gt;') the minimum, or if equality is allowed.
  /// Only relevant if a minValue has been defined. Default = false.
  final pulumi.Input<bool?>? strictMinEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxValue': ?maxValue,
      'minValue': ?minValue,
      'statistic': statistic,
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
      statistic: pulumi.decodeInput(map['statistic'], pulumi.decodeString),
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
