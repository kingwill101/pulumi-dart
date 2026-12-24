// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoProtectionPolicyCriteriaMatchingConditionLabelCondition({
  /// The key of the label to match.
  required final pulumi.Input<String> key,

  /// The values of the label to match. A resource matches the condition if its label
  /// value is equal to any of the listed values. Currently, only one value is supported.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
