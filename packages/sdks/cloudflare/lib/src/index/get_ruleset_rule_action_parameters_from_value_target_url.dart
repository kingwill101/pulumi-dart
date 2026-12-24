// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersFromValueTargetUrl({
  /// An expression that evaluates to a URL to redirect the request to.
  required final pulumi.Input<String> expression,

  /// A URL to redirect the request to.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': expression, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
