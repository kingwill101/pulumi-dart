import 'package:pulumi/pulumi.dart' as pulumi;

/// The schema type.
enum SchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueXml("Xml");

  static SchemaType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Xml" => .valueXml,
    _ => throw ArgumentError('Unknown SchemaType value: $value'),
  };
}
