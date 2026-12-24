import 'package:pulumi/pulumi.dart' as pulumi;

/// Transfer Storage Blobs or Tables
enum DataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlob("Blob"),
  valueTable("Table");

  static DataType fromValue(String value) => switch (value) {
    "Blob" => .valueBlob,
    "Table" => .valueTable,
    _ => throw ArgumentError('Unknown DataType value: $value'),
  };
}
