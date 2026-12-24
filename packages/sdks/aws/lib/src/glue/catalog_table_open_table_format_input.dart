// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_open_table_format_input_iceberg_input.dart';

class const CatalogTableOpenTableFormatInput({
  /// Configuration block for iceberg table config. See `icebergInput` below.
  required final pulumi.Input<CatalogTableOpenTableFormatInputIcebergInput>
  icebergInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergInput':
          pulumi.Input.mapInputValue<
            CatalogTableOpenTableFormatInputIcebergInput,
            Map<String, dynamic>
          >(icebergInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergInput: pulumi.decodeObjectInput(
        map['icebergInput'],
        CatalogTableOpenTableFormatInputIcebergInput.fromMap,
      ),
    );
  }
}
