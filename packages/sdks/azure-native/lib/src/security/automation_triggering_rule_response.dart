// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rule which is evaluated upon event interception. The rule is configured by comparing a specific value from the event model to an expected value. This comparison is done by using one of the supported operators set.
class const AutomationTriggeringRuleResponse({
  /// The expected value.
  final pulumi.Input<String?>? expectedValue,

  /// A valid comparer operator to use. A case-insensitive comparison will be applied for String PropertyType.
  final pulumi.Input<String?>? operator,

  /// The JPath of the entity model property that should be checked.
  final pulumi.Input<String?>? propertyJPath,

  /// The data type of the compared operands (string, integer, floating point number or a boolean [true/false]]
  final pulumi.Input<String?>? propertyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expectedValue': ?expectedValue,
      'operator': ?operator,
      'propertyJPath': ?propertyJPath,
      'propertyType': ?propertyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expectedValue: pulumi.decodeOptionalInput(
        map['expectedValue'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      propertyJPath: pulumi.decodeOptionalInput(
        map['propertyJPath'],
        pulumi.decodeString,
      ),
      propertyType: pulumi.decodeOptionalInput(
        map['propertyType'],
        pulumi.decodeString,
      ),
    );
  }
}
