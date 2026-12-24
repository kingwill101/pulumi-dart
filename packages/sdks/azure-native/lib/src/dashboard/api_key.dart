import 'package:pulumi/pulumi.dart' as pulumi;

/// The api key setting of the Grafana instance.
enum ApiKey(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ApiKey fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown ApiKey value: $value'),
  };
}
