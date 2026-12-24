import 'package:pulumi/pulumi.dart' as pulumi;

/// If Always Serve is enabled, probing for endpoint health will be disabled and endpoints will be included in the traffic routing method.
enum AlwaysServe(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static AlwaysServe fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown AlwaysServe value: $value'),
  };
}
