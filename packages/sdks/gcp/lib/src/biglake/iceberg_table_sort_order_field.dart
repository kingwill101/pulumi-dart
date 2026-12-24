// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergTableSortOrderField({
  /// The sort direction for the sort field. Possible values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// The null ordering for the sort field. Possible values: "nulls-first", "nulls-last".
  required final pulumi.Input<String> nullOrder,

  /// The source field ID for the sort field.
  required final pulumi.Input<int> sourceId,

  /// The transform to apply to the source field.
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
