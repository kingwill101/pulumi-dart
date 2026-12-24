// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOnlineEvaluationConfigRuleFilterValue({
  /// Boolean value for true/false filtering.
  final pulumi.Input<bool?>? booleanValue,

  /// Numeric value for numerical filtering.
  final pulumi.Input<double?>? doubleValue,

  /// String value for text-based filtering.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'doubleValue': ?doubleValue,
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
