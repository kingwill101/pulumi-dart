import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable DNS proxy, disabled by default
enum DNSProxy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDISABLED("DISABLED"),
  valueENABLED("ENABLED");

  static DNSProxy fromValue(String value) => switch (value) {
    "DISABLED" => .valueDISABLED,
    "ENABLED" => .valueENABLED,
    _ => throw ArgumentError('Unknown DNSProxy value: $value'),
  };
}
