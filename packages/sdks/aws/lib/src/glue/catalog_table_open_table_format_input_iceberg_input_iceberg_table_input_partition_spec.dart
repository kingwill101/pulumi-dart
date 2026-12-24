// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input_partition_spec_field.dart';

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpec({
  /// List of partition fields that define how the table data should be partitioned. See `partition_spec.fields` below.
  required final pulumi.Input<
    List<
      CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpecField
    >
  >
  fields,

  /// Unique identifier for this partition specification within the Iceberg table's metadata history.
  final pulumi.Input<int?>? specId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<
              CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpecField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpecField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'specId': ?specId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpecField
              .fromMap,
        ),
      ),
      specId: pulumi.decodeOptionalInput(map['specId'], pulumi.decodeInt),
    );
  }
}
