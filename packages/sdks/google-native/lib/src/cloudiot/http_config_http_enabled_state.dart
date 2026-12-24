import 'package:pulumi/pulumi.dart' as pulumi;

/// If enabled, allows devices to use DeviceService via the HTTP protocol. Otherwise, any requests to DeviceService will fail for this registry.
enum HttpConfigHttpEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  httpStateUnspecified("HTTP_STATE_UNSPECIFIED"),
  httpEnabled("HTTP_ENABLED"),
  httpDisabled("HTTP_DISABLED");

  static HttpConfigHttpEnabledState fromValue(String value) => switch (value) {
    "HTTP_STATE_UNSPECIFIED" => .httpStateUnspecified,
    "HTTP_ENABLED" => .httpEnabled,
    "HTTP_DISABLED" => .httpDisabled,
    _ => throw ArgumentError(
      'Unknown HttpConfigHttpEnabledState value: $value',
    ),
  };
}
