import 'package:pulumi/pulumi.dart' as pulumi;

/// The connection mode used to access CosmosDB account. Type: string.
enum CosmosDbConnectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gateway("Gateway"),
  direct("Direct");

  static CosmosDbConnectionMode fromValue(String value) => switch (value) {
    "Gateway" => .gateway,
    "Direct" => .direct,
    _ => throw ArgumentError('Unknown CosmosDbConnectionMode value: $value'),
  };
}
