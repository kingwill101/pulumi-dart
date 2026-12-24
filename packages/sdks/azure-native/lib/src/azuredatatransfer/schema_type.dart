import 'package:pulumi/pulumi.dart' as pulumi;

/// The Schema Type
enum SchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueXsd("Xsd"),
  valueZip("Zip");

  static SchemaType fromValue(String value) => switch (value) {
    "Xsd" => .valueXsd,
    "Zip" => .valueZip,
    _ => throw ArgumentError('Unknown SchemaType value: $value'),
  };
}
