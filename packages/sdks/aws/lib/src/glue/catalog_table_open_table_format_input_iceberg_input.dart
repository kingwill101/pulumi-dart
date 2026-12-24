// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_open_table_format_input_iceberg_input_iceberg_table_input.dart';

class const CatalogTableOpenTableFormatInputIcebergInput({
  /// Configuration parameters, including table properties and metadata specifications. See `icebergTableInput` below.
  final pulumi.Input<
    CatalogTableOpenTableFormatInputIcebergInputIcebergTableInput?
  >?
  icebergTableInput,

  /// Required metadata operation. Can only be set to CREATE.
  required final pulumi.Input<String> metadataOperation,

  /// Table version for the Iceberg table. Defaults to 2.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergTableInput':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOpenTableFormatInputIcebergInputIcebergTableInput,
            Map<String, dynamic>
          >(icebergTableInput, (value) => value.toMap()),
      'metadataOperation': metadataOperation,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergTableInput: pulumi.decodeOptionalObjectInput(
        map['icebergTableInput'],
        CatalogTableOpenTableFormatInputIcebergInputIcebergTableInput.fromMap,
      ),
      metadataOperation: pulumi.decodeInput(
        map['metadataOperation'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
