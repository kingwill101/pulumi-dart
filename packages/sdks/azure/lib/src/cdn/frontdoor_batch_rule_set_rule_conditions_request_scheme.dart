// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBatchRuleSetRuleConditionsRequestScheme({
  /// A condition operator. Possible values are `Equal` and `NotEqual`.
  required final pulumi.Input<String> operator,

  /// The request protocol to match. Possible values are `HTTP` and `HTTPS`.
  ///
  /// &gt; **Note:** Currently, only a single value may be specified
  required final pulumi.Input<String> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operator': operator, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(map['values'], pulumi.decodeString),
    );
  }
}
