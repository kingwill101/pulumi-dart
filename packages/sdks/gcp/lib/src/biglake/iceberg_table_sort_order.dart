// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_table_sort_order_field.dart';

class const IcebergTableSortOrder({
  /// Structure is documented below.
  required final pulumi.Input<List<IcebergTableSortOrderField>> fields,

  /// (Output)
  /// The unique identifier of the sort order.
  final pulumi.Input<int?>? orderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<IcebergTableSortOrderField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  IcebergTableSortOrderField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'orderId': ?orderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, IcebergTableSortOrderField.fromMap),
      ),
      orderId: pulumi.decodeOptionalInput(map['orderId'], pulumi.decodeInt),
    );
  }
}
