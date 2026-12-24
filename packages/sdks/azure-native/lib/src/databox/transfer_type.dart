import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the data transfer.
enum TransferType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueImportToAzure("ImportToAzure"),
  valueExportFromAzure("ExportFromAzure");

  static TransferType fromValue(String value) => switch (value) {
    "ImportToAzure" => .valueImportToAzure,
    "ExportFromAzure" => .valueExportFromAzure,
    _ => throw ArgumentError('Unknown TransferType value: $value'),
  };
}
