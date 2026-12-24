// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sort_options_sort_order.dart';

class const SortOptions({
  /// The name of the operator corresponding to the field to sort on. The corresponding property must be marked as sortable.
  final pulumi.Input<String?>? operatorName,

  /// Ascending is the default sort order
  final pulumi.Input<SortOptionsSortOrder?>? sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operatorName': ?operatorName,
      'sortOrder':
          ?pulumi.Input.mapOptionalInputValue<SortOptionsSortOrder, String>(
            sortOrder,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operatorName: pulumi.decodeOptionalInput(
        map['operatorName'],
        pulumi.decodeString,
      ),
      sortOrder: pulumi.decodeEnumOptionalInput(
        map['sortOrder'],
        SortOptionsSortOrder.fromValue,
      ),
    );
  }
}
