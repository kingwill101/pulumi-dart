// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointDeliveryRuleCookiesCondition({
  /// List of values for the cookie. This is required if `operator` is not `Any`.
  final pulumi.Input<List<String>?>? matchValues,

  /// Defaults to `false`.
  final pulumi.Input<bool?>? negateCondition,

  /// Valid values are `Any`, `BeginsWith`, `Contains`, `EndsWith`, `Equal`, `GreaterThan`, `GreaterThanOrEqual`, `LessThan` and `LessThanOrEqual`.
  required final pulumi.Input<String> operator,

  /// Name of the cookie.
  required final pulumi.Input<String> selector,

  /// A list of transforms. Valid values are `Lowercase` and `Uppercase`.
  final pulumi.Input<List<String>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': ?matchValues,
      'negateCondition': ?negateCondition,
      'operator': operator,
      'selector': selector,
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
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
