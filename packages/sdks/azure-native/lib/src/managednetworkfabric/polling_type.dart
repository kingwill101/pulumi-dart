import 'package:pulumi/pulumi.dart' as pulumi;

/// Polling type.
enum PollingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePull("Pull"),
  valuePush("Push");

  static PollingType fromValue(String value) => switch (value) {
    "Pull" => .valuePull,
    "Push" => .valuePush,
    _ => throw ArgumentError('Unknown PollingType value: $value'),
  };
}
