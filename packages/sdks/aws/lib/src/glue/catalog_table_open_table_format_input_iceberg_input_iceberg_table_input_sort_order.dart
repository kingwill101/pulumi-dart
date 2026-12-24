// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input_sort_order_field.dart';

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrder({
  /// List of fields and their sort directions that define the ordering criteria for the Iceberg table data. See `sort_order.fields` below.
  required final pulumi.Input<
    List<
      CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrderField
    >
  >
  fields,

  /// Unique identifier for this sort order specification within the Iceberg table's metadata.
  required final pulumi.Input<int> orderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<
              CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrderField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrderField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'orderId': orderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSortOrderField
              .fromMap,
        ),
      ),
      orderId: pulumi.decodeInput(map['orderId'], pulumi.decodeInt),
    );
  }
}
