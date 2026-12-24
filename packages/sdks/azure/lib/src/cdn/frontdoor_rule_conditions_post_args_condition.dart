// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRuleConditionsPostArgsCondition({
  /// One or more string or integer values(e.g. "1") representing the value of the `POST` argument to match. If multiple values are specified, they're evaluated using `OR` logic.
  final pulumi.Input<List<String>?>? matchValues,

  /// If `true` operator becomes the opposite of its value. Possible values `true` or `false`. Defaults to `false`. Details can be found in the `Condition Operator List` below.
  final pulumi.Input<bool?>? negateCondition,

  /// A Conditional operator. Possible values include `Any`, `Equal`, `Contains`, `BeginsWith`, `EndsWith`, `LessThan`, `LessThanOrEqual`, `GreaterThan`, `GreaterThanOrEqual` or `RegEx`. Details can be found in the `Condition Operator List` below.
  required final pulumi.Input<String> operator,

  /// A string value representing the name of the `POST` argument.
  required final pulumi.Input<String> postArgsName,

  /// A Conditional operator. Possible values include `Lowercase`, `RemoveNulls`, `Trim`, `Uppercase`, `UrlDecode` or `UrlEncode`. Details can be found in the `Condition Transform List` below.
  final pulumi.Input<List<String>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': ?matchValues,
      'negateCondition': ?negateCondition,
      'operator': operator,
      'postArgsName': postArgsName,
      'transforms': ?transforms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValues: pulumi.decodeOptionalInput(
        map['matchValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      negateCondition: pulumi.decodeOptionalInput(
        map['negateCondition'],
        pulumi.decodeBool,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      postArgsName: pulumi.decodeInput(
        map['postArgsName'],
        pulumi.decodeString,
      ),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
