// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an automation rule condition with boolean operators.
class const AutomationRuleBooleanConditionResponse({
  final pulumi.Input<List<dynamic>?>? innerConditions,

  /// Describes a boolean condition operator.
  final pulumi.Input<String?>? operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'innerConditions': ?innerConditions,
      'operator': ?operator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      innerConditions: pulumi.decodeOptionalInput(
        map['innerConditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
    );
  }
}
