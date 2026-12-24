import 'package:pulumi/pulumi.dart' as pulumi;

/// state of this rule
enum StateEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDISABLED("DISABLED"),
  valueENABLED("ENABLED");

  static StateEnum fromValue(String value) => switch (value) {
    "DISABLED" => .valueDISABLED,
    "ENABLED" => .valueENABLED,
    _ => throw ArgumentError('Unknown StateEnum value: $value'),
  };
}
