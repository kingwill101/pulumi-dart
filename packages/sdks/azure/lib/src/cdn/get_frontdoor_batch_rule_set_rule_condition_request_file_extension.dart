// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorBatchRuleSetRuleConditionRequestFileExtension({
  /// The operator for this condition.
  required final pulumi.Input<String> operator,

  /// The transforms associated with this condition.
  required final pulumi.Input<List<String>> transforms,

  /// The SSL protocol values associated with this condition.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operator': operator,
      'transforms': transforms,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      transforms: pulumi.decodeInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
