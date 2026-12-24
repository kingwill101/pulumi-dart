// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRuleConditionsRemoteAddressCondition({
  /// For the IP Match or IP Not Match operators: specify one or more IP address ranges. If multiple IP address ranges are specified, they're evaluated using `OR` logic. For the Geo Match or Geo Not Match operators: specify one or more locations using their country code.
  ///
  /// &gt; **Note:** See the `Specifying IP Address Ranges` section below on how to correctly define the `matchValues` field.
  final pulumi.Input<List<String>?>? matchValues,

  /// If `true` operator becomes the opposite of its value. Possible values `true` or `false`. Defaults to `false`. Details can be found in the `Condition Operator List` below.
  final pulumi.Input<bool?>? negateCondition,

  /// The type of the remote address to match. Possible values include `Any`, `GeoMatch` or `IPMatch`. Use the `negateCondition` to specify Not `GeoMatch` or Not `IPMatch`. Defaults to `IPMatch`.
  final pulumi.Input<String?>? operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': ?matchValues,
      'negateCondition': ?negateCondition,
      'operator': ?operator,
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
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
    );
  }
}
