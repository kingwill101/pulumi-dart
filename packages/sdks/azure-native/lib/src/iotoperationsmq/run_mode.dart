import 'package:pulumi/pulumi.dart' as pulumi;

/// The Running Mode of the Broker Deployment.
enum RunMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("auto"),
  distributed("distributed");

  static RunMode fromValue(String value) => switch (value) {
    "auto" => .auto,
    "distributed" => .distributed,
    _ => throw ArgumentError('Unknown RunMode value: $value'),
  };
}
