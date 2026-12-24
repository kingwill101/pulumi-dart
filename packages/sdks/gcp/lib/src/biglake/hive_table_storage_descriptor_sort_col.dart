// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HiveTableStorageDescriptorSortCol({
  /// The column name.
  required final pulumi.Input<String> col,

  /// Sort order: 1 for Ascending, 0 for Descending.
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'col': col, 'order': order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      col: pulumi.decodeInput(map['col'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
