import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction of the schema.
enum SchemaDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSend("Send"),
  valueReceive("Receive");

  static SchemaDirection fromValue(String value) => switch (value) {
    "Send" => .valueSend,
    "Receive" => .valueReceive,
    _ => throw ArgumentError('Unknown SchemaDirection value: $value'),
  };
}
