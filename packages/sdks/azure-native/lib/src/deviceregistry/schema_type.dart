import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the schema.
enum SchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  messageSchema("MessageSchema");

  static SchemaType fromValue(String value) => switch (value) {
    "MessageSchema" => .messageSchema,
    _ => throw ArgumentError('Unknown SchemaType value: $value'),
  };
}
