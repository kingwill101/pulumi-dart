import 'package:pulumi/pulumi.dart' as pulumi;

enum SchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAvro("Avro");

  static SchemaType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Avro" => .valueAvro,
    _ => throw ArgumentError('Unknown SchemaType value: $value'),
  };
}
