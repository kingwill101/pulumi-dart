// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataQualityRulesRuleStatisticRangeExpectation({
  /// The maximum column value allowed for a row to pass this validation.
  required final pulumi.Input<String> maxValue,

  /// The minimum column value allowed for a row to pass this validation.
  required final pulumi.Input<String> minValue,

  /// The list of aggregate metrics a rule can be evaluated against.
  /// Possible values: ["STATISTIC_UNDEFINED", "MEAN", "MIN", "MAX"]
  required final pulumi.Input<String> statistic,

  /// Whether each value needs to be strictly lesser than ('&lt;') the maximum, or if equality is allowed.
  required final pulumi.Input<bool> strictMaxEnabled,

  /// Whether each value needs to be strictly greater than ('&gt;') the minimum, or if equality is allowed.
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
