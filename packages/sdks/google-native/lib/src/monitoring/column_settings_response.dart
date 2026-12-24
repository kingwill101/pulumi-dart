// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The persistent settings for a table's columns.
class const ColumnSettingsResponse({
  /// The id of the column.
  required final pulumi.Input<String> column,

  /// Whether the column should be visible on page load.
  required final pulumi.Input<bool> visible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'column': column, 'visible': visible};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      visible: pulumi.decodeInput(map['visible'], pulumi.decodeBool),
    );
  }
}
