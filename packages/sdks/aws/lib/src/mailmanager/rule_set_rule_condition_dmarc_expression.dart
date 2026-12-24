// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleConditionDmarcExpression({
  /// DMARC policy matching operator. Valid values are `EQUALS` and `NOT_EQUALS`.
  required final pulumi.Input<String> operator,

  /// List of DMARC policy values. Valid values are `NONE`, `QUARANTINE`, and `REJECT`.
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
