// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTableStorageDescriptorSortColumn({
  /// Name of the column.
  required final pulumi.Input<String> column,

  /// Whether the column is sorted in ascending (`1`) or descending order (`0`).
  required final pulumi.Input<int> sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'column': column, 'sortOrder': sortOrder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      sortOrder: pulumi.decodeInput(map['sortOrder'], pulumi.decodeInt),
    );
  }
}
