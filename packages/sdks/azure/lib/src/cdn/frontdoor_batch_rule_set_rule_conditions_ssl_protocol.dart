// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBatchRuleSetRuleConditionsSslProtocol({
  /// A condition operator. Possible values are `Equal` and `NotEqual`.
  required final pulumi.Input<String> operator,

  /// A list of one or more SSL protocol values. Possible values are `TLSv1`, `TLSv1.1`, and `TLSv1.2`.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operator': operator, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
