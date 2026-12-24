import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether traffic is bypassed for Logging/Metrics/AzureServices. Possible values are any combination of Logging|Metrics|AzureServices (For example, "Logging, Metrics"), or None to bypass none of those traffics.
enum Bypass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueLogging("Logging"),
  valueMetrics("Metrics"),
  valueAzureServices("AzureServices");

  static Bypass fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Logging" => .valueLogging,
    "Metrics" => .valueMetrics,
    "AzureServices" => .valueAzureServices,
    _ => throw ArgumentError('Unknown Bypass value: $value'),
  };
}
