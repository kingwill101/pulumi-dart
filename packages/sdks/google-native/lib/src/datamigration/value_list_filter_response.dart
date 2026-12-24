// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A list of values to filter by in ConditionalColumnSetValue
class const ValueListFilterResponse({
  /// Whether to ignore case when filtering by values. Defaults to false
  required final pulumi.Input<bool> ignoreCase,

  /// Indicates whether the filter matches rows with values that are present in the list or those with values not present in it.
  required final pulumi.Input<String> valuePresentList,

  /// The list to be used to filter by
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreCase': ignoreCase,
      'valuePresentList': valuePresentList,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreCase: pulumi.decodeInput(map['ignoreCase'], pulumi.decodeBool),
      valuePresentList: pulumi.decodeInput(
        map['valuePresentList'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
