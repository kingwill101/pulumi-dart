// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Process name filter for dependency map visualization apis
class const ProcessNameFilter({
  /// Operator for process name filter
  required final pulumi.Input<dynamic> operator,

  /// List of process names on which the operator should be applied
  required final pulumi.Input<List<String>> processNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operator': operator,
      'processNames': processNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeInput(map['operator'], (value) => value),
      processNames: pulumi.decodeInput(
        map['processNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
