import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the schema definition.
enum SchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  protocolBuffer("PROTOCOL_BUFFER"),
  avro("AVRO");

  static SchemaType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "PROTOCOL_BUFFER" => .protocolBuffer,
    "AVRO" => .avro,
    _ => throw ArgumentError('Unknown SchemaType value: $value'),
  };
}
