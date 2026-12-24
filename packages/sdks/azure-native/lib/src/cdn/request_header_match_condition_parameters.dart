// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for RequestHeader match conditions
class RequestHeaderMatchConditionParameters {
  /// The match value for the condition of the delivery rule
  final pulumi.Input<List<String>?>? matchValues;

  /// Describes if this is negate condition or not
  final pulumi.Input<bool?>? negateCondition;

  /// Describes operator to be matched
  final pulumi.Input<dynamic> operator;

  /// Name of Header to be matched
  final pulumi.Input<String?>? selector;

  /// List of transforms
  final pulumi.Input<List<dynamic>?>? transforms;

  /// Expected value is 'DeliveryRuleRequestHeaderConditionParameters'.
  final pulumi.Input<String> typeName;

  /// Creates a new [RequestHeaderMatchConditionParameters].
  /// [matchValues] The match value for the condition of the delivery rule
  /// [negateCondition] Describes if this is negate condition or not
  /// [operator] Describes operator to be matched
  /// [selector] Name of Header to be matched
  /// [transforms] List of transforms
  /// [typeName] Expected value is 'DeliveryRuleRequestHeaderConditionParameters'.
  new({
    this.matchValues,
    pulumi.Input<bool?>? negateCondition,
    required this.operator,
    this.selector,
    this.transforms,
    required this.typeName,
  }) : negateCondition = negateCondition ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': ?matchValues,
      'negateCondition': ?negateCondition,
      'operator': operator,
      'selector': ?selector,
      'transforms': ?transforms,
      'typeName': typeName,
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
      operator: pulumi.decodeInput(map['operator'], (value) => value),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
