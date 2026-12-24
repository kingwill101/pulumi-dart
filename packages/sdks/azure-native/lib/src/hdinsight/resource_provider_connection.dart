import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction for the resource provider connection.
enum ResourceProviderConnection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInbound("Inbound"),
  valueOutbound("Outbound");

  static ResourceProviderConnection fromValue(String value) => switch (value) {
    "Inbound" => .valueInbound,
    "Outbound" => .valueOutbound,
    _ => throw ArgumentError(
      'Unknown ResourceProviderConnection value: $value',
    ),
  };
}
