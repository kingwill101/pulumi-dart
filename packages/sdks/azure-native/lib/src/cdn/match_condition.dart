// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Define match conditions
class const MatchCondition({
  /// List of possible match values.
  required final pulumi.Input<List<String>> matchValue,

  /// Match variable to compare against.
  required final pulumi.Input<dynamic> matchVariable,

  /// Describes if the result of this condition should be negated.
  final pulumi.Input<bool?>? negateCondition,

  /// Describes operator to be matched
  required final pulumi.Input<dynamic> operator,

  /// Selector can used to match a specific key for QueryString, Cookies, RequestHeader or PostArgs.
  final pulumi.Input<String?>? selector,

  /// List of transforms.
  final pulumi.Input<List<dynamic>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValue': matchValue,
      'matchVariable': matchVariable,
      'negateCondition': ?negateCondition,
      'operator': operator,
      'selector': ?selector,
      'transforms': ?transforms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValue: pulumi.decodeInput(
        map['matchValue'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchVariable: pulumi.decodeInput(map['matchVariable'], (value) => value),
      negateCondition: pulumi.decodeOptionalInput(
        map['negateCondition'],
        pulumi.decodeBool,
      ),
      operator: pulumi.decodeInput(map['operator'], (value) => value),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
