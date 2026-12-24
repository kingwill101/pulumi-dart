// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Table display options that can be reused.
class const TableDisplayOptionsResponse({
  /// Optional. This field is unused and has been replaced by TimeSeriesTable.column_settings
  required final pulumi.Input<List<String>> shownColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'shownColumns': shownColumns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shownColumns: pulumi.decodeInput(
        map['shownColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
