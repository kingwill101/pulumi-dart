import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the peering.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDirect("Direct"),
  valueExchange("Exchange");

  static Kind fromValue(String value) => switch (value) {
    "Direct" => .valueDirect,
    "Exchange" => .valueExchange,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
