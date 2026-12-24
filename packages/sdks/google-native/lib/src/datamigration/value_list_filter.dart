// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'value_list_filter_value_present_list.dart';

/// A list of values to filter by in ConditionalColumnSetValue
class const ValueListFilter({
  /// Whether to ignore case when filtering by values. Defaults to false
  required final pulumi.Input<bool> ignoreCase,

  /// Indicates whether the filter matches rows with values that are present in the list or those with values not present in it.
  required final pulumi.Input<ValueListFilterValuePresentList> valuePresentList,

  /// The list to be used to filter by
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreCase': ignoreCase,
      'valuePresentList':
          pulumi.Input.mapInputValue<ValueListFilterValuePresentList, String>(
            valuePresentList,
            (value) => value.wireValue,
          ),
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreCase: pulumi.decodeInput(map['ignoreCase'], pulumi.decodeBool),
      valuePresentList: pulumi.decodeEnumInput(
        map['valuePresentList'],
        ValueListFilterValuePresentList.fromValue,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
