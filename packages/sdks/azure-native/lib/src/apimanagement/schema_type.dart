import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema Type. Immutable.
enum SchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  xml("xml"),
  json("json");

  static SchemaType fromValue(String value) => switch (value) {
    "xml" => .xml,
    "json" => .json,
    _ => throw ArgumentError('Unknown SchemaType value: $value'),
  };
}
