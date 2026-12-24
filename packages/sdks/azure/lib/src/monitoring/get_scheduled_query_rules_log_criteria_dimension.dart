// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetScheduledQueryRulesLogCriteriaDimension({
  /// Specifies the name of the scheduled query rule.
  required final pulumi.Input<String> name,

  /// Operator for dimension values.
  required final pulumi.Input<String> operator,

  /// List of dimension values.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'operator': operator,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
