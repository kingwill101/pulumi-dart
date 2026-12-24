// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrderField({
  /// Sort direction for this field. Valid values: `asc`, `desc`.
  required final pulumi.Input<String> direction,

  /// Ordering behavior for null values in this field. Valid values: `nulls-first`, `nulls-last`.
  required final pulumi.Input<String> nullOrder,
  required final pulumi.Input<int> sourceId,
  required final pulumi.Input<String> transform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'nullOrder': nullOrder,
      'sourceId': sourceId,
      'transform': transform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      nullOrder: pulumi.decodeInput(map['nullOrder'], pulumi.decodeString),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeInt),
      transform: pulumi.decodeInput(map['transform'], pulumi.decodeString),
    );
  }
}
