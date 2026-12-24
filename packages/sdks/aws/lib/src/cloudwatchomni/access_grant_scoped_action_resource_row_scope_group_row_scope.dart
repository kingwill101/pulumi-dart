// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessGrantScopedActionResourceRowScopeGroupRowScope({
  /// Field the filter applies to, for example `serviceName`. Must be 1-256 characters.
  required final pulumi.Input<String> field,

  /// Match operator. Valid value is `IN`.
  required final pulumi.Input<String> operator,

  /// Set of 1-100 values the field is matched against, each 1-256 characters. CloudWatch Omni stores the values sorted and without duplicates.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': field,
      'operator': operator,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
