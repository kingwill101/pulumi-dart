// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationSourceRuleSetRule({
  /// A value that will be compared with the value in `propertyPath`.
  required final pulumi.Input<String> expectedValue,

  /// The comparison operator to use, must be one of: `Contains`, `EndsWith`, `Equals`, `GreaterThan`, `GreaterThanOrEqualTo`, `LesserThan`, `LesserThanOrEqualTo`, `NotEquals`, `StartsWith`
  required final pulumi.Input<String> operator,

  /// The JPath of the entity model property that should be checked.
  required final pulumi.Input<String> propertyPath,

  /// The data type of the compared operands, must be one of: `Integer`, `String`, `Boolean` or `Number`.
  ///
  /// &gt; **Note:** The schema for Security Center alerts (when `eventSource` is "Alerts") [can be found here](https://docs.microsoft.com/azure/security-center/alerts-schemas?tabs=schema-continuousexport)
  required final pulumi.Input<String> propertyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expectedValue': expectedValue,
      'operator': operator,
      'propertyPath': propertyPath,
      'propertyType': propertyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expectedValue: pulumi.decodeInput(
        map['expectedValue'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      propertyPath: pulumi.decodeInput(
        map['propertyPath'],
        pulumi.decodeString,
      ),
      propertyType: pulumi.decodeInput(
        map['propertyType'],
        pulumi.decodeString,
      ),
    );
  }
}
