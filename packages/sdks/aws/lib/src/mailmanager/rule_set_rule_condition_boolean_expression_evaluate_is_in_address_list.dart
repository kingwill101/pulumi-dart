// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleConditionBooleanExpressionEvaluateIsInAddressList({
  /// List containing exactly one address list ARN or identifier.
  required final pulumi.Input<List<String>> addressLists,

  /// Email authentication attribute to evaluate. Valid values are `SPF` and `DKIM`.
  required final pulumi.Input<String> attribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressLists': addressLists,
      'attribute': attribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressLists: pulumi.decodeInput(
        map['addressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
    );
  }
}
