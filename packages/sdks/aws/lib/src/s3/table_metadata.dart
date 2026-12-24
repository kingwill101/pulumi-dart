// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_metadata_iceberg.dart';

class const TableMetadata({
  /// Details about the metadata for an Iceberg table. This block defines the schema structure for the Apache Iceberg table format. See `iceberg` below.
  required final pulumi.Input<TableMetadataIceberg> iceberg,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iceberg':
          pulumi.Input.mapInputValue<
            TableMetadataIceberg,
            Map<String, dynamic>
          >(iceberg, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iceberg: pulumi.decodeObjectInput(
        map['iceberg'],
        TableMetadataIceberg.fromMap,
      ),
    );
  }
}
